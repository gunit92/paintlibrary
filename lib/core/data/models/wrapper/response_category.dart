import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/category_model.dart';

part 'response_category.g.dart';

@JsonSerializable()
class ResponseCategory {
  @JsonKey(name: 'status_code')
  final int? statusCode;

  @JsonKey(name: 'message')
  final String? message;

  @JsonKey(name: 'data')
  final List<CategoryModel>? data;

  ResponseCategory({this.statusCode, this.message, this.data});

  factory ResponseCategory.fromJson(Map<String, dynamic> json) =>
      _$ResponseCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseCategoryToJson(this);
}
