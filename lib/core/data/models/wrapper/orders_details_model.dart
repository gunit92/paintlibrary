import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/order_product_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/user_model.dart';

part 'orders_details_model.g.dart'; // Required for code generation

@JsonSerializable()
class OrdersDetailsModel {
  @JsonKey(name: '_id')
  final String? productId;
  final String? title;
  final List<String>? images;
  final String? quantity;
  final int? pricePerMonth;
  final int? totalPrice;
  final String? rentalPeriod;
  final String? address;
  final DateTime? bookingDate;
  final ProductsModel? product;
  final List<String>? rentalMonths;


  OrdersDetailsModel(
      this.productId,
      this.title,
      this.images,
      this.quantity,
      this.pricePerMonth,
      this.totalPrice,
      this.rentalPeriod,
      this.bookingDate,
      this.rentalMonths,
      this.product,
      this.address
      ); // Factory constructor for creating a new instance from a map

  factory OrdersDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$OrdersDetailsModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$OrdersDetailsModelToJson(this);
}