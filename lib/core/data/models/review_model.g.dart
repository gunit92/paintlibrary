// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReviewModel _$ReviewModelFromJson(Map<String, dynamic> json) => ReviewModel(
      json['_id'] as String,
      DateTime.parse(json['createdAt'] as String),
      json['rating'] as num,
      json['review'] as String,
      FranchiseModel.fromJson(json['customerId'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReviewModelToJson(ReviewModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'rating': instance.rating,
      'review': instance.review,
      'customerId': instance.customerId,
    };
