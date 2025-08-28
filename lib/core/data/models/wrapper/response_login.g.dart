// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLogin _$ResponseLoginFromJson(Map<String, dynamic> json) =>
    ResponseLogin(
      token: json['token'] as String,
      isExisting: json['isExisting'] as bool,
      user: json['user'],
    );

Map<String, dynamic> _$ResponseLoginToJson(ResponseLogin instance) =>
    <String, dynamic>{
      'isExisting': instance.isExisting,
      'token': instance.token,
      'user': instance.user,
    };
