// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DashboardModel _$DashboardModelFromJson(Map<String, dynamic> json) =>
    DashboardModel(
      orderId: json['orderId'] as String?,
      productId: json['productId'] as String?,
      customerName: json['customerName'] as String?,
      pickupLocation: json['pickupLocation'] as String?,
      deliveryLocation: json['deliveryLocation'] as String?,
      franchiseOwnerId: json['franchiseOwnerId'] as String?,
      franchiseOwnerName: json['franchiseOwnerName'] as String?,
      franchiseOwnerLocation: json['franchiseOwnerLocation'] == null
          ? null
          : LocationModel.fromJson(
              json['franchiseOwnerLocation'] as Map<String, dynamic>),
      productImage: json['productImage'] as String?,
      paintingDamageStatus: json['paintingDamageStatus'] as String?,
    );

Map<String, dynamic> _$DashboardModelToJson(DashboardModel instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'productId': instance.productId,
      'customerName': instance.customerName,
      'pickupLocation': instance.pickupLocation,
      'deliveryLocation': instance.deliveryLocation,
      'franchiseOwnerId': instance.franchiseOwnerId,
      'franchiseOwnerName': instance.franchiseOwnerName,
      'franchiseOwnerLocation': instance.franchiseOwnerLocation,
      'productImage': instance.productImage,
      'paintingDamageStatus': instance.paintingDamageStatus,
    };
