// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailabilityModel _$AvailabilityModelFromJson(Map<String, dynamic> json) =>
    AvailabilityModel(
      (json['year'] as num).toInt(),
      (json['month'] as num).toInt(),
      (json['availablePaintings'] as num).toInt(),
      json['month_name'] as String?,
    );

Map<String, dynamic> _$AvailabilityModelToJson(AvailabilityModel instance) =>
    <String, dynamic>{
      'year': instance.year,
      'month': instance.month,
      'availablePaintings': instance.availablePaintings,
      'month_name': instance.month_name,
    };
