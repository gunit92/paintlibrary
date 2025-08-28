import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductsModel {
  @JsonKey(name: '_id')
  final String? id;

  String? productId;
  String? title;
  dynamic category;
  String? paintingType;
  String? canvaType;
  String? size;
  String? frameType;
  String? supplier;
  double? originalPrice;
  double? discount;
  double? totalPrice;
  double? productPrice;
  String? description;
  List<String>? bookingMonths;
  int? averageRating;
  int? reviewCount;
  int? availablePaintings;
  String? customProductId;

  @JsonKey(name: 'purcheseDate')
  DateTime? purchaseDate;

  @JsonKey(name: 'sourceContry')
  String? sourceCountry;

  String? sourceCode;
  List<String>? images = [];
  String? artist;
  String? remark;
  String? paintingSet;
  int? quantity;
  bool? status;
  final bool? isDeleted;

  ProductsModel({
    this.id,
    this.productId,
    this.productPrice,
    required this.title,
    this.category,
    required this.paintingType,
    this.availablePaintings,
    required this.canvaType,
    required this.size,
    required this.frameType,
    required this.supplier,
    required this.originalPrice,
    required this.discount,
    required this.totalPrice,
    required this.description,
    required this.purchaseDate,
    required this.sourceCountry,
    required this.sourceCode,
    required this.artist,
    required this.remark,
    required this.paintingSet,
    required this.quantity,
    this.status,
    required this.isDeleted,
    this.bookingMonths,
    this.customProductId,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsModelToJson(this);
}
