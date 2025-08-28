import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'subscription_model.g.dart'; // Required for code generation

@JsonSerializable()
class SubscriptionModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? genratedSubscriptionId;
  final String? planName;
  final int? planDuration;
  final int? rentAmount;
  final List<LocationModel>? location;
  @JsonKey(name: 'description')
  final String? subscriptionDescription;
  final int? depositAmount;
  final int? registrationAmount;
  final int? paintingCount;
  Map<String,dynamic>? remainingPaintingCount;
  final int? remainingMonths;
  final int? totalBooked;
  final int? walletBalance;
  final int? deposite;
  bool? status;
  bool? isActive;
  bool? isExpired;
  bool? isUpcoming;
  final bool? isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? startDate;
  final DateTime? endDate;
  FranchiseModel? customerId;
  SubscriptionModel? planId;
  SubscriptionModel? subscription;
  Map<String,dynamic>? remainingPaintingCountPerMonth;

  SubscriptionModel(
      this.id,
      this.genratedSubscriptionId,
      this.planName,
      this.planDuration,
      this.rentAmount,
      this.location,
      this.subscriptionDescription,
      this.depositAmount,
      this.registrationAmount,
      this.paintingCount,
      this.isDeleted,
      this.isExpired,
      this.isActive,
      this.isUpcoming,
      this.createdAt,
      this.updatedAt,
      this.startDate,
      this.endDate,
      this.remainingPaintingCount,
      this.remainingMonths,
      this.totalBooked,
      this.walletBalance,
      this.deposite,
      this.subscription,
      );

  // Factory constructor for creating a new instance from a map
  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);


  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);
}