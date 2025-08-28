import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'delivery_more_details_model.g.dart'; // Required for code generation

@JsonSerializable()
class DeliveryMoreDetailsModel {
  // final String id;
  final String? deliveryBoyId;
  final String? deliveryBoyName;
  // LocationModel? franchiseLocation;
  final int? contactNo;
  final int? alternateContactNo;
  final String? email;
  final String? address;
  final String? city;
  final String? reference1;
  final String? reference2;
  final String? aadharCard;
  final String? panCard;
  final String? createdAt;
  final String? updatedAt;

  DeliveryMoreDetailsModel({
    // required this.id,
    this.deliveryBoyId,
    this.deliveryBoyName,
    this.contactNo,
    this.alternateContactNo,
    this.email,
    this.address,
    this.city,
    this.reference1,
    this.reference2,
    this.aadharCard,
    this.panCard,
    this.createdAt,
    this.updatedAt,
  });

  // Factory constructor for creating a new instance from a map
  factory DeliveryMoreDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryMoreDetailsModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$DeliveryMoreDetailsModelToJson(this);
}
