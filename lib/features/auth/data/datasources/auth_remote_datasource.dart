import '../../domain/entities/auth_entities.dart';
import '../models/auth_response_model.dart';
import '../../../core/error/exceptions.dart';
import '../../../core/utils/logger.dart';

/// Abstract Remote Data Source for Authentication
/// This interface defines contracts for remote authentication operations
abstract class AuthRemoteDataSource {
  /// Perform login operation
  /// Throws [ServerException] if login fails
  Future<LoginResponseModel> login({
    required String phoneNumber,
    required String password,
  });

  /// Perform logout operation
  Future<void> logout();

  /// Refresh authentication token
  /// Throws [ServerException] if refresh fails
  Future<AuthTokenEntity> refreshToken({
    required String refreshToken,
  });

  /// Register new user
  /// Throws [ServerException] if registration fails
  Future<LoginResponseModel> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String role,
  });

  /// Get current user profile from server
  /// Throws [ServerException] if fetch fails
  Future<UserModel> getCurrentUser();
}

/// Mock Implementation of AuthRemoteDataSource
/// This simulates network calls for testing and development
class MockAuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  /// Mock user data for successful login
  static const String _mockPhoneNumber = '+998901234567';
  static const String _mockPassword = '123456';

  @override
  Future<LoginResponseModel> login({
    required String phoneNumber,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    AppLogger.info('Mock login attempt with phone: $phoneNumber');

    // Validate credentials
    if (phoneNumber == _mockPhoneNumber && password == _mockPassword) {
      final mockUser = UserModel(
        id: '1',
        name: 'Abdullayev Alisher',
        email: 'alisher@example.com',
        phoneNumber: phoneNumber,
        role: 'teacher',
        profileImageUrl: null,
        isActive: true,
        createdAt: DateTime.now(),
      );

      final mockToken = AuthTokenModel(
        accessToken: 'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
        refreshToken: 'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
        expiresIn: 3600,
      );

      final response = LoginResponseModel(
        user: mockUser,
        token: mockToken,
      );

      AppLogger.info('Mock login successful for: $phoneNumber');
      return response;
    } else {
      AppLogger.warning('Mock login failed for: $phoneNumber');
      throw ServerException(
        message: 'Telefon raqami yoki parol noto\'g\'ri',
        statusCode: 401,
      );
    }
  }

  @override
  Future<void> logout() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    AppLogger.info('Mock logout successful');
  }

  @override
  Future<AuthTokenEntity> refreshToken({
    required String refreshToken,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    AppLogger.info('Mock token refresh');

    if (refreshToken.isEmpty) {
      throw ServerException(
        message: 'Refresh token xato',
        statusCode: 401,
      );
    }

    return AuthTokenModel(
      accessToken: 'mock_new_access_token_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: refreshToken,
      expiresIn: 3600,
    );
  }

  @override
  Future<LoginResponseModel> register({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String role,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    AppLogger.info('Mock registration for: $phoneNumber');

    final mockUser = UserModel(
      id: '${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      role: role,
      profileImageUrl: null,
      isActive: true,
      createdAt: DateTime.now(),
    );

    final mockToken = AuthTokenModel(
      accessToken: 'mock_access_token_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'mock_refresh_token_${DateTime.now().millisecondsSinceEpoch}',
      expiresIn: 3600,
    );

    return LoginResponseModel(
      user: mockUser,
      token: mockToken,
    );
  }

  @override
  Future<UserModel> getCurrentUser() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    AppLogger.info('Mock fetch current user');

    return UserModel(
      id: '1',
      name: 'Abdullayev Alisher',
      email: 'alisher@example.com',
      phoneNumber: '+998901234567',
      role: 'teacher',
      profileImageUrl: null,
      isActive: true,
      createdAt: DateTime.now(),
    );
  }
}
