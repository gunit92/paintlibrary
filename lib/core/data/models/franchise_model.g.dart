// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'franchise_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FranchiseModel _$FranchiseModelFromJson(Map<String, dynamic> json) =>
    FranchiseModel(
      sId: json['_id'] as String?,
      fId: json['franchiseowner_id'] as String?,
      dId: json['deliveryboy_id'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      mobNo: json['mob_no'] as String?,
      email: json['email'] as String?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      address: json['address'] as String?,
      status: (json['status'] as num?)?.toInt(),
      adharCard: json['adhar_card'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    )
      ..custId = json['custId'] as String?
      ..remainingPaintingCountPerMonth =
          json['remainingPaintingCountPerMonth'] as Map<String, dynamic>?;

Map<String, dynamic> _$FranchiseModelToJson(FranchiseModel instance) =>
    <String, dynamic>{
      '_id': instance.sId,
      'custId': instance.custId,
      'franchiseowner_id': instance.fId,
      'deliveryboy_id': instance.dId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'mob_no': instance.mobNo,
      'email': instance.email,
      'location': instance.location?.toJson(),
      'address': instance.address,
      'adhar_card': instance.adharCard,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'remainingPaintingCountPerMonth': instance.remainingPaintingCountPerMonth,
    };
