// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_paintings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderPaintingsModel _$OrderPaintingsModelFromJson(Map<String, dynamic> json) =>
    OrderPaintingsModel(
      paintingId: json['paintingId'] == null
          ? null
          : PaintingModel.fromJson(json['paintingId'] as Map<String, dynamic>),
      damageStatus: json['damageStatus'] as String?,
      id: json['_id'] as String?,
    );

Map<String, dynamic> _$OrderPaintingsModelToJson(
        OrderPaintingsModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'paintingId': instance.paintingId,
      'damageStatus': instance.damageStatus,
    };
