import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'response_location.g.dart';

@JsonSerializable()
class ResponseLocation {

  @JsonKey(name: 'status_code')
  final int? statusCode;

  @JsonKey(name: 'message')
  final String? message;

  @JsonKey(name: 'data')
  final List<LocationModel>? data;

  ResponseLocation( {
    this.statusCode,
    this.message,
    this.data
  });

  factory ResponseLocation.fromJson(Map<String, dynamic> json) =>
      _$ResponseLocationFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseLocationToJson(this);
}
