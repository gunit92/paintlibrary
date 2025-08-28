import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'dashboard_model.g.dart'; // Required for code generation

@JsonSerializable()
class DashboardModel {
  final String? orderId;
  final String? productId;
  final String? customerName;
  final String? pickupLocation;
  final String? deliveryLocation;
  final String? franchiseOwnerId;
  final String? franchiseOwnerName;
  final LocationModel? franchiseOwnerLocation;
  final String? productImage;
  final String? paintingDamageStatus;

  DashboardModel({
  this.orderId,
    this.productId,
    this.customerName,
    this.pickupLocation,
    this.deliveryLocation,
    this.franchiseOwnerId,
    this.franchiseOwnerName,
    this.franchiseOwnerLocation,
    this.productImage,
    this.paintingDamageStatus,
  });

  // Factory constructor for creating a new instance from a map
  factory DashboardModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$DashboardModelToJson(this);
}