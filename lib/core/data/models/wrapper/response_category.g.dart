// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCategory _$ResponseCategoryFromJson(Map<String, dynamic> json) =>
    ResponseCategory(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseCategoryToJson(ResponseCategory instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
