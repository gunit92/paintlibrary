import 'package:json_annotation/json_annotation.dart';

import '../cart_model.dart';
import '../cart_order_model.dart';
import 'orders_details_model.dart';

part 'response_cart_order_details.g.dart';

@JsonSerializable()
class ResponseCartOrderDetails {

  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final CartOrderModel? data;


  ResponseCartOrderDetails(this.statusCode, this.message, this.data);

  factory ResponseCartOrderDetails.fromJson(Map<String, dynamic> json) =>
      _$ResponseCartOrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCartOrderDetailsToJson(this);
}
