import 'package:fpdart/fpdart.dart';
import '../../domain/entities/auth_entities.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';
import '../../../core/constants/app_constants.dart';
import '../datasources/auth_remote_datasource.dart';

/// Implementation of AuthRepository
/// Handles data layer logic and error handling
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, LoginResponseEntity>> login({
    required String phoneNumber,
    required String password,
  }) async {
    try {
      AppLogger.info('Login attempt for: $phoneNumber');

      final response = await remoteDataSource.login(
        phoneNumber: phoneNumber,
        password: password,
      );

      AppLogger.info('Login successful for: $phoneNumber');
      return Right(response);
    } on ServerException catch (e) {
      AppLogger.error('Server error during login', e);
      return Left(
        ServerFailure(
          message: e.message,
          statusCode: e.statusCode,
        ),
      );
    } on Exception catch (e) {
      AppLogger.error('Unknown error during login', e);
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      AppLogger.info('Logout operation');
      await remoteDataSource.logout();
      AppLogger.info('Logout successful');
      return const Right(null);
    } on ServerException catch (e) {
      AppLogger.error('Server error during logout', e);
      return Left(ServerFailure(message: e.message));
    } on Exception catch (e) {
      AppLogger.error('Unknown error during logout', e);
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthTokenEntity>> refreshToken({
    required String refreshToken,
  }) async {
    try {
      AppLogger.info('Refreshing token');

      final token = await remoteDataSource.refreshToken(
        refreshToken: refreshToken,
      );

      AppLogger.info('Token refreshed successfully');
      return Right(token);
    } on ServerException catch (e) {
      AppLogger.error('Server error during token refresh', e);
      return Left(UnauthorizedFailure(e.message));
    } on Exception catch (e) {
      AppLogger.error('Unknown error during token refresh', e);
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, LoginResponseEntity>> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String role,
  }) async {
    try {
      AppLogger.info('Registration for: $phoneNumber');

      // Validate inputs before sending to datasource
      final phoneValidation = validatePhoneNumber(phoneNumber);
      if (!phoneValidation) {
        return Left(ValidationFailure('Telefon raqami formati noto\'g\'ri'));
      }

      final passwordValidation = validatePassword(password);
      if (passwordValidation != null) {
        return Left(ValidationFailure(passwordValidation));
      }

      final response = await remoteDataSource.register(
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        password: password,
        role: role,
      );

      AppLogger.info('Registration successful for: $phoneNumber');
      return Right(response);
    } on ServerException catch (e) {
      AppLogger.error('Server error during registration', e);
      return Left(ServerFailure(message: e.message));
    } on Exception catch (e) {
      AppLogger.error('Unknown error during registration', e);
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      AppLogger.info('Fetching current user');

      final user = await remoteDataSource.getCurrentUser();

      AppLogger.info('Current user fetched successfully');
      return Right(user);
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching current user', e);
      if (e.statusCode == 401) {
        return Left(UnauthorizedFailure(e.message));
      }
      return Left(ServerFailure(message: e.message));
    } on Exception catch (e) {
      AppLogger.error('Unknown error fetching current user', e);
      return Left(GenericFailure(e.toString()));
    }
  }

  @override
  Future<bool> isAuthenticated() async {
    try {
      // This would check if token exists in local storage
      // For now, return false as we haven't implemented local storage integration
      return false;
    } catch (e) {
      AppLogger.error('Error checking authentication', e);
      return false;
    }
  }

  @override
  Future<String?> getAuthToken() async {
    try {
      // This would retrieve token from local storage
      // For now, return null
      return null;
    } catch (e) {
      AppLogger.error('Error getting auth token', e);
      return null;
    }
  }

  @override
  bool validatePhoneNumber(String phoneNumber) {
    // Uzbekistan phone number validation
    // Accepts formats: +998XXXXXXXXX, 998XXXXXXXXX, 0XXXXXXXXX
    final phoneRegex = RegExp(r'^(\+998|998|0)[1-9]\d{8}$');
    return phoneRegex.hasMatch(phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), ''));
  }

  @override
  String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Parol talab qilinadi';
    }
    if (password.length < AppConstants.minPasswordLength) {
      return 'Parol kamida ${AppConstants.minPasswordLength} belgi bo\'lishi kerak';
    }
    if (password.length > AppConstants.maxPasswordLength) {
      return 'Parol maksimal ${AppConstants.maxPasswordLength} belgi bo\'lishi kerak';
    }
    return null;
  }
}
