import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'feedback_model.g.dart'; // Required for code generation

@JsonSerializable()
class FeedbackModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? name;
  final String? email;
  final String? mobNo;
  final String? role;
  final LocationModel? location;
  @JsonKey(name: 'feedback_description')
  final String feedbackDescription;

  FeedbackModel({
    required this.id,
    this.name,
    this.email,
    this.mobNo,
    this.role,
    this.location,
    required this.feedbackDescription,
  });

  // Factory constructor for creating a new instance from a map
  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$FeedbackModelToJson(this);
}