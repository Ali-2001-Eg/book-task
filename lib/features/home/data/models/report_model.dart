import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'report_model.g.dart';

@JsonSerializable()
class ReportModel extends Equatable {
  @JsonKey(name: 'total_users')
  final int? totalUsers;
  @JsonKey(name: 'active_users')
  final int? activeUsers;
  @JsonKey(name: 'banned_users')
  final int? bannedUsers;
  @JsonKey(name: 'new_users_last_7_days')
  final int? newUsersLast7Days;

  const ReportModel({
    this.totalUsers,
    this.activeUsers,
    this.bannedUsers,
    this.newUsersLast7Days,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) =>
      _$ReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportModelToJson(this);

  @override
  List<Object?> get props =>
      [totalUsers, activeUsers, bannedUsers, newUsersLast7Days];
}
