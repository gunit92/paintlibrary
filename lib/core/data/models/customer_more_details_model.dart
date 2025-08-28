import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

part 'customer_more_details_model.g.dart'; // Required for code generation

@JsonSerializable()
class CustomerMoreDetailsModel{

  final String? customerId;
  final String? customerName;
  final String? planName;
  final int? contactNo;
  final int? alternateContactNo;
  final String? email;
  final String? address;
  final String? interiorType;
  final int? monthlyRental;
  final int? pinCode;
  final String? preferenceCategory;
  final String? dob;
  final String? franchiseTerritoryCode;
  final String? reference1;
  final String? reference2;
  final String? aadhar;
  final String? addressProof;
  final SubscriptionModel? subscription;

  CustomerMoreDetailsModel({
    this.customerId,
    this.planName,
    this.customerName,
    this.contactNo,
    this.alternateContactNo,
    this.email,
    this.address,
    this.interiorType,
    this.monthlyRental,
    this.pinCode,
    this.preferenceCategory,
    this.dob,
    this.franchiseTerritoryCode,
    this.reference1,
    this.reference2,
    this.aadhar,
    this.addressProof,
    this.subscription,
  });

  // Factory constructor for creating a new instance from a map
  factory CustomerMoreDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerMoreDetailsModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$CustomerMoreDetailsModelToJson(this);
}
