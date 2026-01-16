import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class UserModel extends Equatable {
  @HiveField(0)
  @JsonKey(name: 'user')
  final UserData? userData;
  @HiveField(1)
  final String? token;

  const UserModel({this.userData, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({UserData? userData, String? token}) {
    return UserModel(
      userData: userData ?? this.userData,
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [userData, token];
}

@HiveType(typeId: 1)
@JsonSerializable()
class UserData extends Equatable {
  @HiveField(0)
  final int? id;
  @HiveField(1)
  final String? name;
  @HiveField(2)
  final String? email;
  @HiveField(3)
  @JsonKey(name: 'email_verified_at')
  final String? emailVerifiedAt;
  @HiveField(4)
  final String? role;
  @HiveField(5)
  @JsonKey(name: 'verification_code')
  final String? verificationCode;
  @HiveField(6)
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @HiveField(7)
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @HiveField(8)
  @JsonKey(name: 'is_banned')
  final bool? isBanned;

  const UserData({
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

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);

  Map<String, dynamic> toJson() => _$UserDataToJson(this);

  UserData copyWith({
    int? id,
    String? name,
    String? email,
    String? emailVerifiedAt,
    String? role,
    String? verificationCode,
    String? createdAt,
    String? updatedAt,
    bool? isBanned,
  }) {
    return UserData(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
      role: role ?? this.role,
      verificationCode: verificationCode ?? this.verificationCode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isBanned: isBanned ?? this.isBanned,
    );
  }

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
    isBanned,
  ];
}
