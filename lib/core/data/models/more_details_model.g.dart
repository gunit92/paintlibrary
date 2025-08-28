// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'more_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoreDetailsModel _$MoreDetailsModelFromJson(Map<String, dynamic> json) =>
    MoreDetailsModel(
      franchiseOwnerId: json['franchiseOwnerId'] as String,
      franchiseeName: json['franchiseeName'] as String,
      firmName: json['firmsName'] as String,
      contactNo: (json['contactNo'] as num).toInt(),
      alternateContactNo: (json['alternateContactNo'] as num).toInt(),
      email: json['emailId'] as String,
      dob: json['dob'] as String?,
      type: json['type'] as String,
      territoryCode: json['territoryCode'] as String,
      address: json['address'] as String,
      territoryLocation: json['territoryLocation'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
      pinCode: (json['pinCode'] as num).toInt(),
      panNo: json['panNo'] as String,
      aadharNo: json['aadharNo'] as String,
      gstNo: json['gstNo'] as String,
      franchiseeType: json['franchiseeType'] as String,
      concernClusterCode: (json['concernClusterCode'] as num).toInt(),
      concernAreaCode: (json['concernAreaCode'] as num).toInt(),
      concernRegionCode: (json['concernRegionCode'] as num).toInt(),
      concernStateCode: (json['concernStateCode'] as num).toInt(),
      concernZoneCode: (json['concernZoneCode'] as num).toInt(),
      concernCountryCode: (json['concernCountryCode'] as num).toInt(),
      bankDetails: json['bankDetails'] as String,
    );

Map<String, dynamic> _$MoreDetailsModelToJson(MoreDetailsModel instance) =>
    <String, dynamic>{
      'franchiseOwnerId': instance.franchiseOwnerId,
      'franchiseeName': instance.franchiseeName,
      'firmsName': instance.firmName,
      'contactNo': instance.contactNo,
      'alternateContactNo': instance.alternateContactNo,
      'emailId': instance.email,
      'dob': instance.dob,
      'type': instance.type,
      'territoryCode': instance.territoryCode,
      'address': instance.address,
      'territoryLocation': instance.territoryLocation,
      'city': instance.city,
      'state': instance.state,
      'country': instance.country,
      'pinCode': instance.pinCode,
      'panNo': instance.panNo,
      'aadharNo': instance.aadharNo,
      'gstNo': instance.gstNo,
      'franchiseeType': instance.franchiseeType,
      'concernClusterCode': instance.concernClusterCode,
      'concernAreaCode': instance.concernAreaCode,
      'concernRegionCode': instance.concernRegionCode,
      'concernStateCode': instance.concernStateCode,
      'concernZoneCode': instance.concernZoneCode,
      'concernCountryCode': instance.concernCountryCode,
      'bankDetails': instance.bankDetails,
    };
