// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_wishlist.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResponseWishList _$ResponseWishListFromJson(Map<String, dynamic> json) =>
    ResponseWishList(
      (json['status_code'] as num).toInt(),
      json['message'] as String,
      (json['data'] as List<dynamic>)
          .map((e) => WishListModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResponseWishListToJson(ResponseWishList instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };
