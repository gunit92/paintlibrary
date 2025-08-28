import 'package:json_annotation/json_annotation.dart';
import 'orders_details_model.dart';

part 'response_order_details.g.dart';

@JsonSerializable()
class ResponseOrderDetails {

  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final OrdersDetailsModel? data;


  ResponseOrderDetails(this.statusCode, this.message, this.data);

  factory ResponseOrderDetails.fromJson(Map<String, dynamic> json) =>
      _$ResponseOrderDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseOrderDetailsToJson(this);
}
