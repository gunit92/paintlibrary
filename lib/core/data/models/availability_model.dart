import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

part 'availability_model.g.dart'; // Required for code generation

@JsonSerializable()
class AvailabilityModel {
  final int year;
  final int month;
  final int availablePaintings;
  final String? month_name;


  AvailabilityModel(this.year, this.month, this.availablePaintings, this.month_name); // Factory constructor for creating a new instance from a map
  factory AvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$AvailabilityModelToJson(this);
}
