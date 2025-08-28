import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/product_model.dart';

part 'cart_model.g.dart'; // Required for code generation

@JsonSerializable()
class CartModel {
  dynamic deliverTo;
  num cartTotal;
  final List<ProductsModel>? products;


  CartModel(this.deliverTo, this.products,this.cartTotal);

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$CartModelToJson(this);
}
