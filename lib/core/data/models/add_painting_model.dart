import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/user_model.dart';

part 'add_painting_model.g.dart';

@JsonSerializable()
class AddPaintingModel {

  @JsonKey(name: 'status_code')
  final int? statusCode;
  final String? message;
  final PaintingModel? data;

  AddPaintingModel({this.statusCode, this.message, this.data});

  factory AddPaintingModel.fromJson(Map<String, dynamic> json) =>
      _$AddPaintingModelFromJson(json);
  Map<String, dynamic> toJson() => _$AddPaintingModelToJson(this);
}

@JsonSerializable()
class PaintingModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? productId;
  final String? paintingId;
  final FranchiseModel? franchiseOwner;
  final String? paintingSet;
  final String? damageStatus;
  final String? barcodeImage; 
  final String? qrCode;
  final int? status;
  final bool? isBooked;
  final String? sId;
  final int? iV;

  PaintingModel( {
    this.id,
    this.productId,
    this.paintingId,
    this.franchiseOwner,
    this.damageStatus,
    this.barcodeImage,
    this.qrCode,
    this.status,
    this.isBooked,
    this.paintingSet,
    this.sId,
    this.iV,
  });

  factory PaintingModel.fromJson(Map<String, dynamic> json) => _$PaintingModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaintingModelToJson(this);
}
