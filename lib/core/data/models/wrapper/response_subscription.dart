import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

part 'response_subscription.g.dart'; // Required for code generation

@JsonSerializable()
class SubscriptionResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String? message;
  final List<SubscriptionModel> data;

  SubscriptionResponse({
    required this.statusCode,
    this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory SubscriptionResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$SubscriptionResponseToJson(this);

}
