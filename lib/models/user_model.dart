import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

// Part file for code generation
part 'user_model.g.dart';

// Represents user roles
enum UserRole {
  @JsonValue('user')
  user,
  @JsonValue('trainer')
  trainer,
  @JsonValue('admin')
  admin,
}

/// A data model for User, including JSON serialization methods.
/// This mirrors the UserEntity but includes serialization.
@JsonSerializable()
class UserModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? profileImageUrl;
  final UserRole role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.profileImageUrl,
    this.role = UserRole.user,
  });

  /// Factory constructor to create a [UserModel] from a JSON map.
  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  /// Converts this [UserModel] instance to a JSON map.
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Creates a new [UserModel] instance with updated fields.
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImageUrl,
    UserRole? role,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role ?? this.role,
    );
  }

  @override
  List<Object?> get props => [id, name, email, profileImageUrl, role];
}