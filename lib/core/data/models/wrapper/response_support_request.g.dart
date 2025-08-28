// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_support_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportRequestResponse _$SupportRequestResponseFromJson(
        Map<String, dynamic> json) =>
    SupportRequestResponse(
      statusCode: (json['status_code'] as num).toInt(),
      message: json['message'] as String,
      data: (json['data'] as List<dynamic>)
          .map((e) => SupportRequestModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SupportRequestResponseToJson(
        SupportRequestResponse instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
