// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportModel _$ReportModelFromJson(Map<String, dynamic> json) => ReportModel(
      totalUsers: (json['total_users'] as num?)?.toInt(),
      activeUsers: (json['active_users'] as num?)?.toInt(),
      bannedUsers: (json['banned_users'] as num?)?.toInt(),
      newUsersLast7Days: (json['new_users_last_7_days'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReportModelToJson(ReportModel instance) =>
    <String, dynamic>{
      'total_users': instance.totalUsers,
      'active_users': instance.activeUsers,
      'banned_users': instance.bannedUsers,
      'new_users_last_7_days': instance.newUsersLast7Days,
    };
