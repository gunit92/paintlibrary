// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationModel _$LocationModelFromJson(Map<String, dynamic> json) =>
    LocationModel(
      json['country'] as String?,
      json['state'] as String?,
      json['city'] as String?,
      json['area'] as String?,
      json['streetLocation'] as String?,
      json['pinCode'] as String?,
      (json['status'] as num?)?.toInt(),
    )
      ..id = json['_id'] as String?
      ..selected = json['selected'] as bool?;

Map<String, dynamic> _$LocationModelToJson(LocationModel instance) =>
    <String, dynamic>{
      'country': instance.country,
      'state': instance.state,
      'city': instance.city,
      'area': instance.area,
      'streetLocation': instance.streetLocation,
      'pinCode': instance.pinCode,
      '_id': instance.id,
      'status': instance.status,
      'selected': instance.selected,
    };
