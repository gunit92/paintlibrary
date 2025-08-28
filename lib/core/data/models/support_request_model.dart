import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'support_request_model.g.dart'; // Required for code generation

@JsonSerializable()
class SupportRequestModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? email;
  @JsonKey(name: 'mobilenumber')
  final String? mobNo;
  @JsonKey(name: 'userType')
  final String? role;
  final LocationModel? location;
  @JsonKey(name: 'feedbackdescription')
  final String description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  SupportRequestModel({
    required this.id,
    this.name,
    this.email,
    this.mobNo,
    this.role,
    this.location,
    required this.description,
    this.createdAt,
    this.updatedAt,
  });

  // Factory constructor for creating a new instance from a map
  factory SupportRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SupportRequestModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$SupportRequestModelToJson(this);
}
