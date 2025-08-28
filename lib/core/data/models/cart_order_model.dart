import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/wrapper/orders_details_model.dart';

part 'cart_order_model.g.dart';

@JsonSerializable()
class CartOrderModel {

  final int? orderTotal;
  final List<OrdersDetailsModel> orderDetails;


  CartOrderModel(this.orderTotal, this.orderDetails);

  factory CartOrderModel.fromJson(Map<String, dynamic> json) =>
      _$CartOrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$CartOrderModelToJson(this);
}
