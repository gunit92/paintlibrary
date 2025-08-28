import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/order_paintings_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';

part 'order_product_model.g.dart';

@JsonSerializable(explicitToJson: true)
class OrderProductsModel {
  @JsonKey(name: '_id')
  final String? id;
  final ProductsModel? productId;
  final ProductsModel? replaceProductId;
  final List<OrderPaintingsModel>? paintings;
  final List<OrderPaintingsModel>? replacePaintings;
  final int? quantity;
  final int? price;
  final int? totalPrice;
  final int? rentalPeriod;
  final DateTime? bookingDate;
  final DateTime? bookingEndDate;
  final List<String>? rentalMonths;

  OrderProductsModel({
    this.id,
    this.productId,
    this.replaceProductId,
    this.paintings,
    this.replacePaintings,
    this.quantity,
    this.price,
    this.totalPrice,
    this.rentalPeriod,
    this.bookingDate,
    this.bookingEndDate,
    this.rentalMonths,
  });

  factory OrderProductsModel.fromJson(Map<String, dynamic> json) =>
      _$OrderProductsModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrderProductsModelToJson(this);
}
