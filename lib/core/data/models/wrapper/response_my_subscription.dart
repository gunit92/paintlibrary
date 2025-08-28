import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

part 'response_my_subscription.g.dart'; // Required for code generation

@JsonSerializable()
class MySubscriptionResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final SubscriptionModel? data;

  MySubscriptionResponse({
    required this.statusCode,
    required this.message,
    this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory MySubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$MySubscriptionResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$MySubscriptionResponseToJson(this);
}
