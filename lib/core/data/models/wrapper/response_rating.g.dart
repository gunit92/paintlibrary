// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseRating _$ResponseRatingFromJson(Map<String, dynamic> json) =>
    ResponseRating(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      (json['data'] as List<dynamic>)
          .map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseRatingToJson(ResponseRating instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
