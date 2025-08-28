import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/dashboard_model.dart';

part 'response_dashboard.g.dart'; // Required for code generation

@JsonSerializable()
class DashboardResponse {
  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<DashboardModel> data;

  DashboardResponse({
    required this.statusCode,
    required this.message,
    required this.data,
  });

  // Factory constructor for creating a new instance from a map
  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      _$DashboardResponseFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$DashboardResponseToJson(this);
}
