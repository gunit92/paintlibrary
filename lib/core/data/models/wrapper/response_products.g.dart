// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_products.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseProducts _$ResponseProductsFromJson(Map<String, dynamic> json) =>
    ResponseProducts(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ProductsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseProductsToJson(ResponseProducts instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
