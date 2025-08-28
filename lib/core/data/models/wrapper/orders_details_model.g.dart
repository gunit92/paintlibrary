// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrdersDetailsModel _$OrdersDetailsModelFromJson(Map<String, dynamic> json) =>
    OrdersDetailsModel(
      json['_id'] as String?,
      json['title'] as String?,
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
      json['quantity'] as String?,
      (json['pricePerMonth'] as num?)?.toInt(),
      (json['totalPrice'] as num?)?.toInt(),
      json['rentalPeriod'] as String?,
      json['bookingDate'] == null
          ? null
          : DateTime.parse(json['bookingDate'] as String),
      (json['rentalMonths'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      json['product'] == null
          ? null
          : ProductsModel.fromJson(json['product'] as Map<String, dynamic>),
      json['address'] as String?,
    );

Map<String, dynamic> _$OrdersDetailsModelToJson(OrdersDetailsModel instance) =>
    <String, dynamic>{
      '_id': instance.productId,
      'title': instance.title,
      'images': instance.images,
      'quantity': instance.quantity,
      'pricePerMonth': instance.pricePerMonth,
      'totalPrice': instance.totalPrice,
      'rentalPeriod': instance.rentalPeriod,
      'address': instance.address,
      'bookingDate': instance.bookingDate?.toIso8601String(),
      'product': instance.product,
      'rentalMonths': instance.rentalMonths,
    };
