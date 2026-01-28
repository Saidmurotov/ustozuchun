import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/auth_entities.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../../core/error/failures.dart';
import '../../../core/utils/logger.dart';

// ==================== EVENTS ====================

/// Base event for LoginBloc
abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

/// Event triggered when phone number changes
class PhoneNumberChanged extends LoginEvent {
  final String phoneNumber;

  const PhoneNumberChanged(this.phoneNumber);

  @override
  List<Object?> get props => [phoneNumber];
}

/// Event triggered when password changes
class PasswordChanged extends LoginEvent {
  final String password;

  const PasswordChanged(this.password);

  @override
  List<Object?> get props => [password];
}

/// Event triggered when password visibility toggle is pressed
class PasswordVisibilityToggled extends LoginEvent {
  const PasswordVisibilityToggled();
}

/// Event triggered when login form is submitted
class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}

/// Event triggered to reset login state
class LoginReset extends LoginEvent {
  const LoginReset();
}

// ==================== STATES ====================

/// Base state for LoginBloc
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class LoginInitial extends LoginState {
  const LoginInitial();
}

/// Loading state
class LoginLoading extends LoginState {
  const LoginLoading();
}

/// Success state
class LoginSuccess extends LoginState {
  final LoginResponseEntity response;

  const LoginSuccess({required this.response});

  @override
  List<Object?> get props => [response];
}

/// Failure state
class LoginFailure extends LoginState {
  final String message;
  final Failure failure;

  const LoginFailure({
    required this.message,
    required this.failure,
  });

  @override
  List<Object?> get props => [message, failure];
}

/// Form validation state
class LoginFormState extends LoginState {
  final String phoneNumber;
  final String password;
  final bool isPasswordVisible;
  final bool isPhoneValid;
  final bool isPasswordValid;
  final bool isFormValid;

  const LoginFormState({
    required this.phoneNumber,
    required this.password,
    required this.isPasswordVisible,
    required this.isPhoneValid,
    required this.isPasswordValid,
    required this.isFormValid,
  });

  @override
  List<Object?> get props => [
        phoneNumber,
        password,
        isPasswordVisible,
        isPhoneValid,
        isPasswordValid,
        isFormValid,
      ];
}

// ==================== BLOC ====================

/// LoginBloc handles authentication login logic
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;

  // Form state
  String _phoneNumber = '';
  String _password = '';
  bool _isPasswordVisible = false;

  LoginBloc({required this.loginUseCase}) : super(const LoginInitial()) {
    // Register event handlers
    on<PhoneNumberChanged>(_onPhoneNumberChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<PasswordVisibilityToggled>(_onPasswordVisibilityToggled);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LoginReset>(_onLoginReset);
  }

  /// Handle phone number change
  Future<void> _onPhoneNumberChanged(
    PhoneNumberChanged event,
    Emitter<LoginState> emit,
  ) async {
    _phoneNumber = event.phoneNumber;
    _updateFormState(emit);
  }

  /// Handle password change
  Future<void> _onPasswordChanged(
    PasswordChanged event,
    Emitter<LoginState> emit,
  ) async {
    _password = event.password;
    _updateFormState(emit);
  }

  /// Handle password visibility toggle
  Future<void> _onPasswordVisibilityToggled(
    PasswordVisibilityToggled event,
    Emitter<LoginState> emit,
  ) async {
    _isPasswordVisible = !_isPasswordVisible;
    _updateFormState(emit);
  }

  /// Handle login submission
  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    AppLogger.info('Login submitted with phone: $_phoneNumber');

    // Emit loading state
    emit(const LoginLoading());

    // Call login usecase
    final result = await loginUseCase(
      LoginParams(
        phoneNumber: _phoneNumber,
        password: _password,
      ),
    );

    // Handle result
    result.fold(
      (failure) {
        AppLogger.error('Login failed: ${failure.message}');
        emit(LoginFailure(
          message: failure.message,
          failure: failure,
        ));
      },
      (response) {
        AppLogger.info('Login successful');
        emit(LoginSuccess(response: response));
      },
    );
  }

  /// Handle login reset
  Future<void> _onLoginReset(
    LoginReset event,
    Emitter<LoginState> emit,
  ) async {
    _phoneNumber = '';
    _password = '';
    _isPasswordVisible = false;
    emit(const LoginInitial());
  }

  /// Update form state and validate
  void _updateFormState(Emitter<LoginState> emit) {
    final isPhoneValid = _isPhoneValid(_phoneNumber);
    final isPasswordValid = _isPasswordValid(_password);
    final isFormValid = isPhoneValid && isPasswordValid;

    emit(LoginFormState(
      phoneNumber: _phoneNumber,
      password: _password,
      isPasswordVisible: _isPasswordVisible,
      isPhoneValid: isPhoneValid,
      isPasswordValid: isPasswordValid,
      isFormValid: isFormValid,
    ));
  }

  /// Validate phone number format
  bool _isPhoneValid(String phoneNumber) {
    if (phoneNumber.isEmpty) return false;

    // Normalize phone number
    final normalized = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');

    // Check if it matches Uzbekistan phone format
    final phoneRegex = RegExp(r'^(\+998|998|0)[1-9]\d{8}$');
    return phoneRegex.hasMatch(normalized);
  }

  /// Validate password
  bool _isPasswordValid(String password) {
    return password.isNotEmpty && password.length >= 6;
  }
}
