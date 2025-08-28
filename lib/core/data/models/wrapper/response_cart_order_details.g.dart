// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_cart_order_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCartOrderDetails _$ResponseCartOrderDetailsFromJson(
        Map<String, dynamic> json) =>
    ResponseCartOrderDetails(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      json['data'] == null
          ? null
          :
      CartOrderModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseCartOrderDetailsToJson(
        ResponseCartOrderDetails instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
