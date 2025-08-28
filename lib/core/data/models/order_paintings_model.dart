import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

part 'order_paintings_model.g.dart'; // Required for code generation

@JsonSerializable()
class OrderPaintingsModel{
  @JsonKey(name: '_id')
  final String? id;
  final PaintingModel? paintingId;
  final String? damageStatus;

  OrderPaintingsModel({
    this.paintingId,
    this.damageStatus,
    required this.id,
  });

  // Factory constructor for creating a new instance from a map
  factory OrderPaintingsModel.fromJson(Map<String, dynamic> json) =>
      _$OrderPaintingsModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$OrderPaintingsModelToJson(this);
}