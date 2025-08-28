// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) =>
    NotificationModel(
      id: json['_id'] as String,
      userType: json['userType'] as String,
      userId: json['userId'] as String,
      subject: json['subject'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      action: json['action'] as String,
      subjectId: json['subjectId'] as String,
      status: json['status'] as String,
      reason: json['reason'] as String?,
      creatorName: json['creatorName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      routeName: json['routeName'] as String?,
      routeArgs: json['routeArgs'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$NotificationModelToJson(NotificationModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userType': instance.userType,
      'userId': instance.userId,
      'subject': instance.subject,
      'title': instance.title,
      'body': instance.body,
      'action': instance.action,
      'subjectId': instance.subjectId,
      'status': instance.status,
      'reason': instance.reason,
      'creatorName': instance.creatorName,
      'createdAt': instance.createdAt.toIso8601String(),
      'routeName': instance.routeName,
      'routeArgs': instance.routeArgs,
    };
