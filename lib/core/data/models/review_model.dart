import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/user_model.dart';

part 'review_model.g.dart'; // Required for code generation

@JsonSerializable()
class ReviewModel {
  @JsonKey(name: '_id')
  String id;
  DateTime createdAt;
  num rating;
  String review;
  final FranchiseModel customerId;


  ReviewModel(
      this.id, this.createdAt, this.rating, this.review, this.customerId);

  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
