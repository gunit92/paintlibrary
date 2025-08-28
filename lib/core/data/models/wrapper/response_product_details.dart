import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_availability.dart';

part 'response_product_details.g.dart';

@JsonSerializable()
class ResponseProductsDetails {
  @JsonKey(name: 'status_code')
  final int statusCode;

  @JsonKey(name: 'message')
  final String message;

  @JsonKey(name: 'data')
  final ProductAvailability data;

  ResponseProductsDetails(this.statusCode, this.message, this.data);
  factory ResponseProductsDetails.fromJson(Map<String, dynamic> json) =>
      _$ResponseProductsDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseProductsDetailsToJson(this);
}
