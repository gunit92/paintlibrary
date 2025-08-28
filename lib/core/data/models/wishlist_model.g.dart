// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishListModel _$WishListModelFromJson(Map<String, dynamic> json) =>
    WishListModel(
      json['_id'] as String,
      DateTime.parse(json['addedAt'] as String),
      ProductsModel.fromJson(json['productId'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WishListModelToJson(WishListModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'addedAt': instance.addedAt.toIso8601String(),
      'productId': instance.productId,
    };
