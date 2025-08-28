// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_more_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryMoreDetailsModel _$DeliveryMoreDetailsModelFromJson(
        Map<String, dynamic> json) =>
    DeliveryMoreDetailsModel(
      deliveryBoyId: json['deliveryBoyId'] as String?,
      deliveryBoyName: json['deliveryBoyName'] as String?,
      contactNo: (json['contactNo'] as num?)?.toInt(),
      alternateContactNo: (json['alternateContactNo'] as num?)?.toInt(),
      email: json['email'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      reference1: json['reference1'] as String?,
      reference2: json['reference2'] as String?,
      aadharCard: json['aadharCard'] as String?,
      panCard: json['panCard'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$DeliveryMoreDetailsModelToJson(
        DeliveryMoreDetailsModel instance) =>
    <String, dynamic>{
      'deliveryBoyId': instance.deliveryBoyId,
      'deliveryBoyName': instance.deliveryBoyName,
      'contactNo': instance.contactNo,
      'alternateContactNo': instance.alternateContactNo,
      'email': instance.email,
      'address': instance.address,
      'city': instance.city,
      'reference1': instance.reference1,
      'reference2': instance.reference2,
      'aadharCard': instance.aadharCard,
      'panCard': instance.panCard,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
