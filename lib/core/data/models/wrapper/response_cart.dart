import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/cart_model.dart';

part 'response_cart.g.dart';

@JsonSerializable()
class ResponseCart {

  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final CartModel data;


  ResponseCart(this.statusCode, this.message, this.data);

  factory ResponseCart.fromJson(Map<String, dynamic> json) =>
      _$ResponseCartFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCartToJson(this);
}
