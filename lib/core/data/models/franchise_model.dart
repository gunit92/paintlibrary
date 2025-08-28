import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/location_model.dart';

part 'franchise_model.g.dart'; // This will be generated automatically

@JsonSerializable(explicitToJson: true)
class FranchiseModel {
  @JsonKey(name: '_id')
  String? sId;
  String? custId;
  @JsonKey(name: 'franchiseowner_id')
  String? fId;
  @JsonKey(name: 'deliveryboy_id')
  String? dId;
  @JsonKey(name: 'first_name')
  String? firstName;
  @JsonKey(name: 'last_name')
  String? lastName;
  @JsonKey(name: 'mob_no')
  String? mobNo;

  String? email;
  LocationModel? location;
  String? address;
  @JsonKey(name: 'adhar_card')
  String? adharCard;
  int? status;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;
  Map<String,dynamic>? remainingPaintingCountPerMonth;

  FranchiseModel({
    this.sId,
    this.fId,
    this.dId,
    this.firstName,
    this.lastName,
    this.mobNo,
    this.email,
    this.location,
    this.address,
    this.status,
    this.adharCard,
    this.createdAt,
  });

  factory FranchiseModel.fromJson(Map<String, dynamic> json) =>
      _$FranchiseModelFromJson(json);

  Map<String, dynamic> toJson() => _$FranchiseModelToJson(this);
}