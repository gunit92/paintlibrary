// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_my_subscription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MySubscriptionResponse _$MySubscriptionResponseFromJson(
        Map<String, dynamic> json) =>
    MySubscriptionResponse(
      statusCode: (json['status_code'] as num).toInt(),
      message: json['message'] as String,
      data: json['data'] == null
          ? null
          : SubscriptionModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MySubscriptionResponseToJson(
        MySubscriptionResponse instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
