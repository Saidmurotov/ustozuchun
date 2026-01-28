import 'package:equatable/equatable.dart';

/// User Entity - Represents a user in the application
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String role; // 'teacher' or 'student'
  final String? profileImageUrl;
  final bool isActive;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.role,
    this.profileImageUrl,
    this.isActive = true,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phoneNumber,
        role,
        profileImageUrl,
        isActive,
        createdAt,
      ];
}

/// Authentication Token Entity
class AuthTokenEntity extends Equatable {
  final String accessToken;
  final String refreshToken;
  final int expiresIn;

  const AuthTokenEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresIn,
  });

  @override
  List<Object?> get props => [accessToken, refreshToken, expiresIn];
}

/// Login Response Entity
class LoginResponseEntity extends Equatable {
  final UserEntity user;
  final AuthTokenEntity token;

  const LoginResponseEntity({
    required this.user,
    required this.token,
  });

  @override
  List<Object?> get props => [user, token];
}
