import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/product_model.dart';

import '../availability_model.dart';

part 'response_product_availability.g.dart';

@JsonSerializable()
class ProductAvailability {

  @JsonKey(name: 'availabilityByMonth')
  final List<AvailabilityModel> availabilityByMonth;

  final ProductsModel product;
  final bool? isAddedInWishlist;
  final String? averageRating;


  ProductAvailability(this.availabilityByMonth, this.product, this.isAddedInWishlist, this.averageRating);

  factory ProductAvailability.fromJson(Map<String, dynamic> json) =>
      _$ProductAvailabilityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductAvailabilityToJson(this);
}
