// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_all_orders.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersResponse _$OrdersResponseFromJson(Map<String, dynamic> json) =>
    OrdersResponse(
      statusCode: (json['status_code'] as num).toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>)
          .map((e) => OrdersModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrdersResponseToJson(OrdersResponse instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
