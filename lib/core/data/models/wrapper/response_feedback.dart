import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';

part 'response_feedback.g.dart'; // Required for code generation

@JsonSerializable()
class FeedbackResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<FeedbackModel> data;

  FeedbackResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory FeedbackResponse.fromJson(Map<String, dynamic> json) =>
      _$FeedbackResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$FeedbackResponseToJson(this);
}
