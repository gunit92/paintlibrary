import 'package:json_annotation/json_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable()
class LocationModel {
  final String? country;
  final String? state;
  final String? city;
  final String? area;
  final String? streetLocation;
  final String? pinCode;
  @JsonKey(name: "_id")
  String? id;
  int? status;
  bool? selected;

  LocationModel(
      this.country,
      this.state,
      this.city,
      this.area,
      this.streetLocation,
      this.pinCode,
      this.status,
      );

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}
