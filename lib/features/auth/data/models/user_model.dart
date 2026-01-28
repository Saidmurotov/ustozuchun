import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/auth_entities.dart';

part 'user_model.g.dart';

/// User Model extending UserEntity
/// This model is responsible for JSON serialization/deserialization
@JsonSerializable(explicitToJson: true)
class UserModel extends UserEntity {
  const UserModel({
    required String id,
    required String name,
    required String email,
    required String phoneNumber,
    required String role,
    String? profileImageUrl,
    bool isActive = true,
    required DateTime createdAt,
  }) : super(
    id: id,
    name: name,
    email: email,
    phoneNumber: phoneNumber,
    role: role,
    profileImageUrl: profileImageUrl,
    isActive: isActive,
    createdAt: createdAt,
  );

  /// Create a copy of UserModel with optional parameter changes
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? role,
    String? profileImageUrl,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      role: role ?? this.role,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Convert from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String,
      role: json['role'] as String,
      profileImageUrl: json['profileImageUrl'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phoneNumber': phoneNumber,
    'role': role,
    'profileImageUrl': profileImageUrl,
    'isActive': isActive,
    'createdAt': createdAt.toIso8601String(),
  };
}
