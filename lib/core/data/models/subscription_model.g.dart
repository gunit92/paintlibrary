// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    SubscriptionModel(
      json['_id'] as String?,
      json['genratedSubscriptionId'] as String?,
      json['planName'] as String?,
      (json['planDuration'] as num?)?.toInt(),
      (json['rentAmount'] as num?)?.toInt(),
      (json['location'] as List<dynamic>?)
          ?.map((e) => LocationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      json['description'] as String?,
      (json['depositAmount'] as num?)?.toInt(),
      (json['registrationAmount'] as num?)?.toInt(),
      (json['paintingCount'] as num?)?.toInt(),
      json['isDeleted'] as bool?,
      json['isExpired'] as bool?,
      json['isActive'] as bool?,
      json['isUpcoming'] as bool?,
      json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      json['remainingPaintingCount'] as Map<String, dynamic>?,
      (json['remainingMonths'] as num?)?.toInt(),
      (json['totalBooked'] as num?)?.toInt(),
      (json['walletBalance'] as num?)?.toInt(),
      (json['deposite'] as num?)?.toInt(),
      json['subscription'] == null
          ? null
          : SubscriptionModel.fromJson(
              json['subscription'] as Map<String, dynamic>),
    )
      ..status = json['status'] as bool?
      ..customerId = json['customerId'] == null
          ? null
          : FranchiseModel.fromJson(json['customerId'] as Map<String, dynamic>)
      ..planId = json['planId'] == null
          ? null
          : SubscriptionModel.fromJson(json['planId'] as Map<String, dynamic>)
      ..remainingPaintingCountPerMonth =
          json['remainingPaintingCountPerMonth'] as Map<String, dynamic>?;

Map<String, dynamic> _$SubscriptionModelToJson(SubscriptionModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'genratedSubscriptionId': instance.genratedSubscriptionId,
      'planName': instance.planName,
      'planDuration': instance.planDuration,
      'rentAmount': instance.rentAmount,
      'location': instance.location,
      'description': instance.subscriptionDescription,
      'depositAmount': instance.depositAmount,
      'registrationAmount': instance.registrationAmount,
      'paintingCount': instance.paintingCount,
      'remainingPaintingCount': instance.remainingPaintingCount,
      'remainingMonths': instance.remainingMonths,
      'totalBooked': instance.totalBooked,
      'walletBalance': instance.walletBalance,
      'deposite': instance.deposite,
      'status': instance.status,
      'isActive': instance.isActive,
      'isExpired': instance.isExpired,
      'isUpcoming': instance.isUpcoming,
      'isDeleted': instance.isDeleted,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'customerId': instance.customerId,
      'planId': instance.planId,
      'subscription': instance.subscription,
      'remainingPaintingCountPerMonth': instance.remainingPaintingCountPerMonth,
    };
