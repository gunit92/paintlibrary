import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/notification_model.dart';

part 'response_notification.g.dart'; // Required for code generation

@JsonSerializable()
class NotificationResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<NotificationModel> data;

  NotificationResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$NotificationResponseToJson(this);
}
