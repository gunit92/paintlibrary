import 'package:json_annotation/json_annotation.dart';

import '../cart_model.dart';
import '../review_model.dart';
import '../wishlist_model.dart';

part 'response_rating.g.dart';

@JsonSerializable()
class ResponseRating {

  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<ReviewModel> data;


  ResponseRating(this.statusCode, this.message, this.data);

  factory ResponseRating.fromJson(Map<String, dynamic> json) =>
      _$ResponseRatingFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseRatingToJson(this);
}
