import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/auth_entities.dart';
import 'user_model.dart';

part 'auth_response_model.g.dart';

/// Authentication Token Model
@JsonSerializable(explicitToJson: true)
class AuthTokenModel extends AuthTokenEntity {
  const AuthTokenModel({
    required String accessToken,
    required String refreshToken,
    required int expiresIn,
  }) : super(
    accessToken: accessToken,
    refreshToken: refreshToken,
    expiresIn: expiresIn,
  );

  /// Create a copy with optional parameter changes
  AuthTokenModel copyWith({
    String? accessToken,
    String? refreshToken,
    int? expiresIn,
  }) {
    return AuthTokenModel(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresIn: expiresIn ?? this.expiresIn,
    );
  }

  /// Convert from JSON
  factory AuthTokenModel.fromJson(Map<String, dynamic> json) {
    return AuthTokenModel(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiresIn: json['expiresIn'] as int,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresIn': expiresIn,
  };
}

/// Login Response Model
@JsonSerializable(explicitToJson: true)
class LoginResponseModel extends LoginResponseEntity {
  const LoginResponseModel({
    required UserModel user,
    required AuthTokenModel token,
  }) : super(
    user: user,
    token: token,
  );

  /// Create a copy with optional parameter changes
  LoginResponseModel copyWith({
    UserModel? user,
    AuthTokenModel? token,
  }) {
    return LoginResponseModel(
      user: user ?? (this.user as UserModel),
      token: token ?? (this.token as AuthTokenModel),
    );
  }

  /// Convert from JSON
  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: AuthTokenModel.fromJson(json['token'] as Map<String, dynamic>),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
    'user': user,
    'token': token,
  };
}
