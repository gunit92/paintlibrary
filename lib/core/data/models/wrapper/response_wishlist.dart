import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/wishlist_model.dart';

part 'response_wishlist.g.dart';

@JsonSerializable()
class ResponseWishList {

  @JsonKey(name: 'status_code')
  final int statusCode;
  final String message;
  final List<WishListModel> data;


  ResponseWishList(this.statusCode, this.message, this.data);

  factory ResponseWishList.fromJson(Map<String, dynamic> json) =>
      _$ResponseWishListFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseWishListToJson(this);
}
