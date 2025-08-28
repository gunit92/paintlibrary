// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartOrderModel _$CartOrderModelFromJson(Map<String, dynamic> json) =>
    CartOrderModel(
      (json['orderTotal'] as num?)?.toInt(),
      (json['orderDetails'] as List<dynamic>)
          .map((e) => OrdersDetailsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CartOrderModelToJson(CartOrderModel instance) =>
    <String, dynamic>{
      'orderTotal': instance.orderTotal,
      'orderDetails': instance.orderDetails,
    };
