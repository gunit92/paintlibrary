// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_franchise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseFranchise _$ResponseFranchiseFromJson(Map<String, dynamic> json) =>
    ResponseFranchise(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => FranchiseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseFranchiseToJson(ResponseFranchise instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
