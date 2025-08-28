import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

part 'response_all_orders.g.dart'; // Required for code generation

@JsonSerializable()
class OrdersResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String? message;
  final List<OrdersModel> data;

  OrdersResponse({
    required this.statusCode,
    this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory OrdersResponse.fromJson(Map<String, dynamic> json) =>
      _$OrdersResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$OrdersResponseToJson(this);
}
