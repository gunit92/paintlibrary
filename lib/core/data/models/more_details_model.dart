import 'package:json_annotation/json_annotation.dart';

part 'more_details_model.g.dart'; // Required for code generation

@JsonSerializable()
class MoreDetailsModel{
  final String franchiseOwnerId;
  final String franchiseeName;
  @JsonKey(name: 'firmsName')
  final String firmName;
  final int contactNo;
  final int alternateContactNo;
  @JsonKey(name: 'emailId')
  final String email;
  final String? dob;
  final String type;
  final String territoryCode;
  final String address;
  final String territoryLocation;
  final String city;
  final String state;
  final String country;
  final int pinCode;
  final String panNo;
  final String aadharNo;
  final String gstNo;
  final String franchiseeType;
  final int concernClusterCode;
  final int concernAreaCode;
  final int concernRegionCode;
  final int concernStateCode;
  final int concernZoneCode;
  final int concernCountryCode;
  final String bankDetails;

  MoreDetailsModel({
    required this.franchiseOwnerId,
    required this.franchiseeName,
    required this.firmName,
    required this.contactNo,
    required this.alternateContactNo,
    required this.email,
    required this.dob,
    required this.type,
    required this.territoryCode,
    required this.address,
    required this.territoryLocation,
    required this.city,
    required this.state,
    required this.country,
    required this.pinCode,
    required this.panNo,
    required this.aadharNo,
    required this.gstNo,
    required this.franchiseeType,
    required this.concernClusterCode,
    required this.concernAreaCode,
    required this.concernRegionCode,
    required this.concernStateCode,
    required this.concernZoneCode,
    required this.concernCountryCode,
    required this.bankDetails,
  });

  // Factory constructor for creating a new instance from a map
  factory MoreDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$MoreDetailsModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$MoreDetailsModelToJson(this);
}
