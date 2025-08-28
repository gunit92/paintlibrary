// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderProductsModel _$OrderProductsModelFromJson(Map<String, dynamic> json) =>
    OrderProductsModel(
      id: json['_id'] as String?,
      productId: json['productId'] == null
          ? null
          : ProductsModel.fromJson(json['productId'] as Map<String, dynamic>),
      replaceProductId: json['replaceProductId'] == null
          ? null
          : ProductsModel.fromJson(
              json['replaceProductId'] as Map<String, dynamic>),
      paintings: (json['paintings'] as List<dynamic>?)
          ?.map((e) => OrderPaintingsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      replacePaintings: (json['replacePaintings'] as List<dynamic>?)
          ?.map((e) => OrderPaintingsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      quantity: (json['quantity'] as num?)?.toInt(),
      price: (json['price'] as num?)?.toInt(),
      totalPrice: (json['totalPrice'] as num?)?.toInt(),
      rentalPeriod: (json['rentalPeriod'] as num?)?.toInt(),
      bookingDate: json['bookingDate'] == null
          ? null
          : DateTime.parse(json['bookingDate'] as String),
      bookingEndDate: json['bookingEndDate'] == null
          ? null
          : DateTime.parse(json['bookingEndDate'] as String),
      rentalMonths: (json['rentalMonths'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$OrderProductsModelToJson(OrderProductsModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'productId': instance.productId?.toJson(),
      'replaceProductId': instance.replaceProductId?.toJson(),
      'paintings': instance.paintings?.map((e) => e.toJson()).toList(),
      'replacePaintings':
          instance.replacePaintings?.map((e) => e.toJson()).toList(),
      'quantity': instance.quantity,
      'price': instance.price,
      'totalPrice': instance.totalPrice,
      'rentalPeriod': instance.rentalPeriod,
      'bookingDate': instance.bookingDate?.toIso8601String(),
      'bookingEndDate': instance.bookingEndDate?.toIso8601String(),
      'rentalMonths': instance.rentalMonths,
    };
