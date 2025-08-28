// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_painting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddPaintingModel _$AddPaintingModelFromJson(Map<String, dynamic> json) =>
    AddPaintingModel(
      statusCode: (json['status_code'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : PaintingModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AddPaintingModelToJson(AddPaintingModel instance) =>
    <String, dynamic>{
      'status_code': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
    };

PaintingModel _$PaintingModelFromJson(Map<String, dynamic> json) =>
    PaintingModel(
      id: json['_id'] as String?,
      productId: json['productId'] as String?,
      paintingId: json['paintingId'] as String?,
      franchiseOwner: json['franchiseOwner'] == null
          ? null
          : FranchiseModel.fromJson(
              json['franchiseOwner'] as Map<String, dynamic>),
      damageStatus: json['damageStatus'] as String?,
      barcodeImage: json['barcodeImage'] as String?,
      qrCode: json['qrCode'] as String?,
      status: (json['status'] as num?)?.toInt(),
      isBooked: json['isBooked'] as bool?,
      paintingSet: json['paintingSet'] as String?,
      sId: json['sId'] as String?,
      iV: (json['iV'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaintingModelToJson(PaintingModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'productId': instance.productId,
      'paintingId': instance.paintingId,
      'franchiseOwner': instance.franchiseOwner,
      'paintingSet': instance.paintingSet,
      'damageStatus': instance.damageStatus,
      'barcodeImage': instance.barcodeImage,
      'qrCode': instance.qrCode,
      'status': instance.status,
      'isBooked': instance.isBooked,
      'sId': instance.sId,
      'iV': instance.iV,
    };
