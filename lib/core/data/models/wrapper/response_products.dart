import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/product_model.dart';

part 'response_products.g.dart';

@JsonSerializable()
class ResponseProducts {
  @JsonKey(name: 'status_code')
  final int? statusCode;

  @JsonKey(name: 'message')
  final String? message;

  @JsonKey(name: 'data')
  final List<ProductsModel>? data;

  ResponseProducts({this.statusCode, this.message, this.data});
  factory ResponseProducts.fromJson(Map<String, dynamic> json) =>
      _$ResponseProductsFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseProductsToJson(this);
}
