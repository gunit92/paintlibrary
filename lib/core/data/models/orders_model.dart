import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/order_product_model.dart';

part 'orders_model.g.dart'; // Required for code generation

@JsonSerializable()
class OrdersModel {
  @JsonKey(name: 'orderCode')
  final String? id;
  final String? pickupLocation;
  final bool? assignedDeliveryBoyStatus;
  final FranchiseModel? assignedDeliveryBoy;
  final FranchiseModel? userId;
  @JsonKey(name: '_id')
  final String? orderId;
  final List<OrderProductsModel>? products;
  final int? orderTotal;
  final String? status;
  final DateTime? orderDate;
  final int? otp;
  final bool? replaceProductStatus;

  OrdersModel({
    this.assignedDeliveryBoyStatus,
    this.assignedDeliveryBoy,
    this.userId,
    this.orderId,
    this.products,
    this.orderTotal,
    this.status,
    this.orderDate,
    this.id,
    this.pickupLocation,
    this.otp,
    this.replaceProductStatus,
  });

  // Factory constructor for creating a new instance from a map
  factory OrdersModel.fromJson(Map<String, dynamic> json) =>
      _$OrdersModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$OrdersModelToJson(this);
}