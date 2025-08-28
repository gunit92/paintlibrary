// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_update_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerUpdateModel _$CustomerUpdateModelFromJson(Map<String, dynamic> json) =>
    CustomerUpdateModel(
      id: json['_id'] as String?,
      customer_Id: json['customer_Id'] as String?,
      custId: json['custId'] as String?,
      type: json['type'] as String?,
      newFirstName: json['newFirstName'] as String?,
      newLastName: json['newLastName'] as String?,
      newPhone: json['newPhone'] as String?,
      newAddress: json['newAddress'] as String?,
      status: (json['status'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CustomerUpdateModelToJson(
        CustomerUpdateModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'customer_Id': instance.customer_Id,
      'custId': instance.custId,
      'type': instance.type,
      'newFirstName': instance.newFirstName,
      'newLastName': instance.newLastName,
      'newPhone': instance.newPhone,
      'newAddress': instance.newAddress,
      'status': instance.status,
    };
