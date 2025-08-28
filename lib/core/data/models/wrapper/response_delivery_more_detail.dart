import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/delivery_more_details_model.dart';

part 'response_delivery_more_detail.g.dart'; // Required for code generation

@JsonSerializable()
class DeliveryMoreDetailResponse {
  final bool? success;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  final String? message;
  final DeliveryMoreDetailsModel? data;

  DeliveryMoreDetailResponse({
    this.success,
    this.statusCode,
    this.message,
    this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory DeliveryMoreDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$DeliveryMoreDetailResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$DeliveryMoreDetailResponseToJson(this);
}
