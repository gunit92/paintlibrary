// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_cart.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCart _$ResponseCartFromJson(Map<String, dynamic> json) => ResponseCart(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      CartModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseCartToJson(ResponseCart instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
