import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/product_model.dart';

part 'wishlist_model.g.dart'; // Required for code generation

@JsonSerializable()
class WishListModel {
  @JsonKey(name: '_id')
  String id;
  DateTime addedAt;
  final ProductsModel productId;


  WishListModel(this.id, this.addedAt, this.productId);

  factory WishListModel.fromJson(Map<String, dynamic> json) =>
      _$WishListModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$WishListModelToJson(this);
}
