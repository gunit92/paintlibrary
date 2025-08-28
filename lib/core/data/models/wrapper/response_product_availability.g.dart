// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'response_product_availability.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductAvailability _$ProductAvailabilityFromJson(Map<String, dynamic> json) =>
    ProductAvailability(
      (json['availabilityByMonth'] as List<dynamic>)
          .map((e) => AvailabilityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ProductsModel.fromJson(json['product'] as Map<String, dynamic>),
      json['isAddedInWishlist'] as bool?,
      json['averageRating'] as String?,
    );

Map<String, dynamic> _$ProductAvailabilityToJson(
        ProductAvailability instance) =>
    <String, dynamic>{
      'availabilityByMonth': instance.availabilityByMonth,
      'product': instance.product,
      'isAddedInWishlist': instance.isAddedInWishlist,
      'averageRating': instance.averageRating,
    };
