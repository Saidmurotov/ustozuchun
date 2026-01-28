import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../../../core/usecase/usecase.dart';
import '../entities/auth_entities.dart';
import '../repositories/auth_repository.dart';

/// Login UseCase Parameters
class LoginParams extends Equatable {
  final String phoneNumber;
  final String password;

  const LoginParams({
    required this.phoneNumber,
    required this.password,
  });

  @override
  List<Object?> get props => [phoneNumber, password];
}

/// Login UseCase
class LoginUseCase implements UseCase<LoginResponseEntity, LoginParams> {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  @override
  Future<Either<Failure, LoginResponseEntity>> call(LoginParams params) async {
    return repository.login(
      phoneNumber: params.phoneNumber,
      password: params.password,
    );
  }
}

/// Logout UseCase
class LogoutUseCase implements UseCaseNoParams<void> {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call() async {
    return repository.logout();
  }
}

/// Refresh Token UseCase Parameters
class RefreshTokenParams extends Equatable {
  final String refreshToken;

  const RefreshTokenParams({required this.refreshToken});

  @override
  List<Object?> get props => [refreshToken];
}

/// Refresh Token UseCase
class RefreshTokenUseCase implements UseCase<AuthTokenEntity, RefreshTokenParams> {
  final AuthRepository repository;

  RefreshTokenUseCase(this.repository);

  @override
  Future<Either<Failure, AuthTokenEntity>> call(RefreshTokenParams params) async {
    return repository.refreshToken(refreshToken: params.refreshToken);
  }
}

/// Register UseCase Parameters
class RegisterParams extends Equatable {
  final String name;
  final String email;
  final String phoneNumber;
  final String password;
  final String role;

  const RegisterParams({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.role,
  });

  @override
  List<Object?> get props => [name, email, phoneNumber, password, role];
}

/// Register UseCase
class RegisterUseCase implements UseCase<LoginResponseEntity, RegisterParams> {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  @override
  Future<Either<Failure, LoginResponseEntity>> call(RegisterParams params) async {
    return repository.register(
      name: params.name,
      email: params.email,
      phoneNumber: params.phoneNumber,
      password: params.password,
      role: params.role,
    );
  }
}

/// Get Current User UseCase
class GetCurrentUserUseCase implements UseCaseNoParams<UserEntity> {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call() async {
    return repository.getCurrentUser();
  }
}

/// Check Authentication UseCase
class CheckAuthenticationUseCase implements UseCaseNoParams<bool> {
  final AuthRepository repository;

  CheckAuthenticationUseCase(this.repository);

  @override
  Future<bool> call() async {
    return repository.isAuthenticated();
  }
}

/// Validate Phone Number UseCase Parameters
class ValidatePhoneNumberParams extends Equatable {
  final String phoneNumber;

  const ValidatePhoneNumberParams({required this.phoneNumber});

  @override
  List<Object?> get props => [phoneNumber];
}

/// Validate Phone Number UseCase
class ValidatePhoneNumberUseCase implements UseCase<bool, ValidatePhoneNumberParams> {
  final AuthRepository repository;

  ValidatePhoneNumberUseCase(this.repository);

  @override
  Future<bool> call(ValidatePhoneNumberParams params) async {
    return repository.validatePhoneNumber(params.phoneNumber);
  }
}

/// Validate Password UseCase Parameters
class ValidatePasswordParams extends Equatable {
  final String password;

  const ValidatePasswordParams({required this.password});

  @override
  List<Object?> get props => [password];
}

/// Validate Password UseCase
class ValidatePasswordUseCase implements UseCase<String?, ValidatePasswordParams> {
  final AuthRepository repository;

  ValidatePasswordUseCase(this.repository);

  @override
  Future<String?> call(ValidatePasswordParams params) async {
    return repository.validatePassword(params.password);
  }
}
