// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServerStatus _$ServerStatusFromJson(Map<String, dynamic> json) => ServerStatus(
      json['message'] as String?,
      (json['status_code'] as num).toInt(),
      json['error'] as String?,
      json['data'],
      json['profile_complete'] as bool?,
      json['_id'] as String?,
      json['token'] as String?,
    )..adharPath = json['adhar_card_path'] as String?;

Map<String, dynamic> _$ServerStatusToJson(ServerStatus instance) =>
    <String, dynamic>{
      'message': instance.message,
      '_id': instance.id,
      'token': instance.token,
      'status_code': instance.code,
      'profile_complete': instance.profileComplete,
      'error': instance.error,
      'adhar_card_path': instance.adharPath,
      'data': instance.data,
    };
