// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_more_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoreDetailResponse _$MoreDetailResponseFromJson(Map<String, dynamic> json) =>
    MoreDetailResponse(
      success: json['success'] as bool?,
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : MoreDetailsModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MoreDetailResponseToJson(MoreDetailResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
