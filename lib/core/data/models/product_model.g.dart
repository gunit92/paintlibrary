// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductsModel _$ProductsModelFromJson(Map<String, dynamic> json) =>
    ProductsModel(
      id: json['_id'] as String?,
      productId: json['productId'] as String?,
      productPrice: (json['productPrice'] as num?)?.toDouble(),
      title: json['title'] as String?,
      category: json['category'],
      paintingType: json['paintingType'] as String?,
      availablePaintings: (json['availablePaintings'] as num?)?.toInt(),
      canvaType: json['canvaType'] as String?,
      size: json['size'] as String?,
      frameType: json['frameType'] as String?,
      supplier: json['supplier'] as String?,
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      discount: (json['discount'] as num?)?.toDouble(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      description: json['description'] as String?,
      purchaseDate: json['purcheseDate'] == null
          ? null
          : DateTime.parse(json['purcheseDate'] as String),
      sourceCountry: json['sourceContry'] as String?,
      sourceCode: json['sourceCode'] as String?,
      artist: json['artist'] as String?,
      remark: json['remark'] as String?,
      paintingSet: json['paintingSet'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
      status: json['status'] as bool?,
      isDeleted: json['isDeleted'] as bool?,
      bookingMonths: (json['bookingMonths'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
          customProductId: json['customProductId'] as String?,
    )
      ..averageRating = (json['averageRating'] as num?)?.toInt()
      ..reviewCount = (json['reviewCount'] as num?)?.toInt()
      ..images =
          (json['images'] as List<dynamic>?)?.map((e) => e as String).toList();

Map<String, dynamic> _$ProductsModelToJson(ProductsModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'productId': instance.productId,
      'title': instance.title,
      'category': instance.category,
      'paintingType': instance.paintingType,
      'canvaType': instance.canvaType,
      'size': instance.size,
      'frameType': instance.frameType,
      'supplier': instance.supplier,
      'originalPrice': instance.originalPrice,
      'discount': instance.discount,
      'totalPrice': instance.totalPrice,
      'productPrice': instance.productPrice,
      'description': instance.description,
      'bookingMonths': instance.bookingMonths,
      'averageRating': instance.averageRating,
      'reviewCount': instance.reviewCount,
      'availablePaintings': instance.availablePaintings,
      'purcheseDate': instance.purchaseDate?.toIso8601String(),
      'sourceContry': instance.sourceCountry,
      'sourceCode': instance.sourceCode,
      'images': instance.images,
      'artist': instance.artist,
      'remark': instance.remark,
      'paintingSet': instance.paintingSet,
      'quantity': instance.quantity,
      'status': instance.status,
      'isDeleted': instance.isDeleted,
      'customProductId': instance.customProductId,
    };
