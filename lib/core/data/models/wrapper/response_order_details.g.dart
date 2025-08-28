// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_order_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseOrderDetails _$ResponseOrderDetailsFromJson(
        Map<String, dynamic> json) =>
    ResponseOrderDetails(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      json['data'] == null
          ? null
          : OrdersDetailsModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseOrderDetailsToJson(
        ResponseOrderDetails instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
