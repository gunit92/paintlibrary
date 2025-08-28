// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refund_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RefundModel _$RefundModelFromJson(Map<String, dynamic> json) => RefundModel(
      json['subscriptionId'] == null
          ? null
          : SubscriptionModel.fromJson(
              json['subscriptionId'] as Map<String, dynamic>),
      id: json['_id'] as String?,
      customerId: json['customerId'] == null
          ? null
          : FranchiseModel.fromJson(json['customerId'] as Map<String, dynamic>),
      amount: (json['amount'] as num?)?.toInt(),
      transactionType: json['transactionType'] as String?,
      details: json['details'] as String?,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$RefundModelToJson(RefundModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'customerId': instance.customerId,
      'amount': instance.amount,
      'transactionType': instance.transactionType,
      'details': instance.details,
      'timestamp': instance.timestamp?.toIso8601String(),
      'subscriptionId': instance.subscriptionId,
    };
