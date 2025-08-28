// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersModel _$OrdersModelFromJson(Map<String, dynamic> json) => OrdersModel(
      assignedDeliveryBoyStatus: json['assignedDeliveryBoyStatus'] as bool?,
      assignedDeliveryBoy: json['assignedDeliveryBoy'] == null
          ? null
          : FranchiseModel.fromJson(
              json['assignedDeliveryBoy'] as Map<String, dynamic>),
      userId: json['userId'] == null
          ? null
          : FranchiseModel.fromJson(json['userId'] as Map<String, dynamic>),
      orderId: json['_id'] as String?,
      products: (json['products'] as List<dynamic>?)
          ?.map((e) => OrderProductsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderTotal: (json['orderTotal'] as num?)?.toInt(),
      status: json['status'] as String?,
      orderDate: json['orderDate'] == null
          ? null
          : DateTime.parse(json['orderDate'] as String),
      id: json['orderCode'] as String?,
      pickupLocation: json['pickupLocation'] as String?,
      otp: (json['otp'] as num?)?.toInt(),
      replaceProductStatus: json['replaceProductStatus'] as bool?,
    );

Map<String, dynamic> _$OrdersModelToJson(OrdersModel instance) =>
    <String, dynamic>{
      'orderCode': instance.id,
      'pickupLocation': instance.pickupLocation,
      'assignedDeliveryBoyStatus': instance.assignedDeliveryBoyStatus,
      'assignedDeliveryBoy': instance.assignedDeliveryBoy,
      'userId': instance.userId,
      '_id': instance.orderId,
      'products': instance.products,
      'orderTotal': instance.orderTotal,
      'status': instance.status,
      'orderDate': instance.orderDate?.toIso8601String(),
      'otp': instance.otp,
      'replaceProductStatus': instance.replaceProductStatus,
    };
