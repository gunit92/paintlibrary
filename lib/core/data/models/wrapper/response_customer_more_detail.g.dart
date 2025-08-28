// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_customer_more_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerMoreDetailsResponse _$CustomerMoreDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    CustomerMoreDetailsResponse(
      success: json['success'] as bool?,
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : CustomerMoreDetailsModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerMoreDetailsResponseToJson(
        CustomerMoreDetailsResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
