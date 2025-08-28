// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_painting_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponsePaintingList _$ResponsePaintingListFromJson(
        Map<String, dynamic> json) =>
    ResponsePaintingList(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => PaintingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponsePaintingListToJson(
        ResponsePaintingList instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
