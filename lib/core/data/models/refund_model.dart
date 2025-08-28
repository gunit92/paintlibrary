import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

part 'refund_model.g.dart'; // Required for code generation

@JsonSerializable()
class RefundModel {
  @JsonKey(name: '_id')
  final String? id;
  final FranchiseModel? customerId;
  final int? amount;
  final String? transactionType;
  final String? details;
  final DateTime? timestamp;
  final SubscriptionModel? subscriptionId;

  RefundModel(
   this.subscriptionId, {
    this.id,
    this.customerId,
    this.amount,
    this.transactionType,
    this.details,
    this.timestamp,
  });

  // Factory constructor for creating a new instance from a map
  factory RefundModel.fromJson(Map<String, dynamic> json) =>
      _$RefundModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$RefundModelToJson(this);
}