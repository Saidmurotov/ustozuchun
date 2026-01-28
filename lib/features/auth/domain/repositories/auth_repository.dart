import 'package:fpdart/fpdart.dart';
import '../../../core/error/failures.dart';
import '../entities/auth_entities.dart';

/// Abstract AuthRepository interface
/// Implements the Dependency Inversion Principle (SOLID)
abstract class AuthRepository {
  /// Login with phone number and password
  /// Returns [LoginResponseEntity] on success or [Failure] on error
  Future<Either<Failure, LoginResponseEntity>> login({
    required String phoneNumber,
    required String password,
  });

  /// Logout current user
  Future<Either<Failure, void>> logout();

  /// Refresh authentication token
  Future<Either<Failure, AuthTokenEntity>> refreshToken({
    required String refreshToken,
  });

  /// Register new user
  Future<Either<Failure, LoginResponseEntity>> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String role,
  });

  /// Get current user profile
  Future<Either<Failure, UserEntity>> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Get stored authentication token
  Future<String?> getAuthToken();

  /// Validate phone number format
  /// Returns [true] if valid, [false] otherwise
  bool validatePhoneNumber(String phoneNumber);

  /// Validate password strength
  /// Returns error message if invalid, null if valid
  String? validatePassword(String password);
}
