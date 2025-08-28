// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_delivery_more_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryMoreDetailResponse _$DeliveryMoreDetailResponseFromJson(
        Map<String, dynamic> json) =>
    DeliveryMoreDetailResponse(
      success: json['success'] as bool?,
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : DeliveryMoreDetailsModel.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DeliveryMoreDetailResponseToJson(
        DeliveryMoreDetailResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
