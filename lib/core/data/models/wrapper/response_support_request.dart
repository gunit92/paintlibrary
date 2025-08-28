import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/support_request_model.dart';

part 'response_support_request.g.dart'; // Required for code generation

@JsonSerializable()
class SupportRequestResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<SupportRequestModel> data;

  SupportRequestResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory SupportRequestResponse.fromJson(Map<String, dynamic> json) =>
      _$SupportRequestResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$SupportRequestResponseToJson(this);
}
