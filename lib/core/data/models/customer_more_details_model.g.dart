// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_more_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerMoreDetailsModel _$CustomerMoreDetailsModelFromJson(
        Map<String, dynamic> json) =>
    CustomerMoreDetailsModel(
      customerId: json['customerId'] as String?,
      planName: json['planName'] as String?,
      customerName: json['customerName'] as String?,
      contactNo: (json['contactNo'] as num?)?.toInt(),
      alternateContactNo: (json['alternateContactNo'] as num?)?.toInt(),
      email: json['email'] as String?,
      address: json['address'] as String?,
      interiorType: json['interiorType'] as String?,
      monthlyRental: (json['monthlyRental'] as num?)?.toInt(),
      pinCode: (json['pinCode'] as num?)?.toInt(),
      preferenceCategory: json['preferenceCategory'] as String?,
      dob: json['dob'] as String?,
      franchiseTerritoryCode: json['franchiseTerritoryCode'] as String?,
      reference1: json['reference1'] as String?,
      reference2: json['reference2'] as String?,
      aadhar: json['aadhar'] as String?,
      addressProof: json['addressProof'] as String?,
      subscription: json['subscription'] == null
          ? null
          : SubscriptionModel.fromJson(
              json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerMoreDetailsModelToJson(
        CustomerMoreDetailsModel instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'planName': instance.planName,
      'contactNo': instance.contactNo,
      'alternateContactNo': instance.alternateContactNo,
      'email': instance.email,
      'address': instance.address,
      'interiorType': instance.interiorType,
      'monthlyRental': instance.monthlyRental,
      'pinCode': instance.pinCode,
      'preferenceCategory': instance.preferenceCategory,
      'dob': instance.dob,
      'franchiseTerritoryCode': instance.franchiseTerritoryCode,
      'reference1': instance.reference1,
      'reference2': instance.reference2,
      'aadhar': instance.aadhar,
      'addressProof': instance.addressProof,
      'subscription': instance.subscription,
    };
