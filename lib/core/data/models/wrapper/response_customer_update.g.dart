// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_customer_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseCustomerUpdate _$ResponseCustomerUpdateFromJson(
        Map<String, dynamic> json) =>
    ResponseCustomerUpdate(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CustomerUpdateModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseCustomerUpdateToJson(
        ResponseCustomerUpdate instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
