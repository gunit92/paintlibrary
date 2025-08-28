import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  @JsonKey(name: '_id')
  String? sId;

  @JsonKey(name: 'category_name')
  String? categoryName;

  bool? status;

  @JsonKey(name: 'is_deleted')
  bool? isDeleted;

  String? createdAt;
  String? updatedAt;

  @JsonKey(name: '__v')
  int? iV;

  CategoryModel(
      {this.sId,
        this.categoryName,
        this.status,
        this.isDeleted,
        this.createdAt,
        this.updatedAt,
        this.iV});

  // Factory method to generate from JSON
  factory CategoryModel.fromJson(Map<String, dynamic> json) => _$CategoryModelFromJson(json);

  // Method to convert the object to JSON
  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}
