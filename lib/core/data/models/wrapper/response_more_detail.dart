import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/more_details_model.dart';

part 'response_more_detail.g.dart'; // Required for code generation

@JsonSerializable()
class MoreDetailResponse {
  final bool? success;
  @JsonKey(name: 'status_code')
  final int? statusCode;
  final String? message;
  final MoreDetailsModel? data;

  MoreDetailResponse({
    this.success,
    this.statusCode,
    this.message,
    this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory MoreDetailResponse.fromJson(Map<String, dynamic> json) =>
      _$MoreDetailResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$MoreDetailResponseToJson(this);
}
