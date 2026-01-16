import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_list_model.g.dart';

@JsonSerializable()
class UserListResponse extends Equatable {
  final List<UserListItem>? users;

  const UserListResponse({this.users});

  factory UserListResponse.fromJson(Map<String, dynamic> json) =>
      _$UserListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserListResponseToJson(this);

  @override
  List<Object?> get props => [users];
}

@JsonSerializable()
class UserListItem extends Equatable {
  final int? id;
  final String? name;
  final String? email;
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  final String? role;
  @JsonKey(name: 'verification_code')
  final String? verificationCode;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'is_banned')
  final bool? isBanned;

  const UserListItem({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.role,
    this.verificationCode,
    this.createdAt,
    this.updatedAt,
    this.isBanned,
  });

  factory UserListItem.fromJson(Map<String, dynamic> json) =>
      _$UserListItemFromJson(json);

  Map<String, dynamic> toJson() => _$UserListItemToJson(this);

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        emailVerifiedAt,
        role,
        verificationCode,
        createdAt,
        updatedAt,
        isBanned
      ];
}
