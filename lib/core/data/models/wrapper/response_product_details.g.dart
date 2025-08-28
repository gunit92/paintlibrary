// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_product_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseProductsDetails _$ResponseProductsDetailsFromJson(
        Map<String, dynamic> json) =>
    ResponseProductsDetails(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      ProductAvailability.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResponseProductsDetailsToJson(
        ResponseProductsDetails instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
