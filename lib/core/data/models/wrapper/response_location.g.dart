// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseLocation _$ResponseLocationFromJson(Map<String, dynamic> json) =>
    ResponseLocation(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseLocationToJson(ResponseLocation instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
