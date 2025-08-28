// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'support_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupportRequestModel _$SupportRequestModelFromJson(Map<String, dynamic> json) =>
    SupportRequestModel(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobNo: json['mobilenumber'] as String?,
      role: json['userType'] as String?,
      location: json['location'] == null
          ? null
          : LocationModel.fromJson(json['location'] as Map<String, dynamic>),
      description: json['feedbackdescription'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SupportRequestModelToJson(
        SupportRequestModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'mobilenumber': instance.mobNo,
      'userType': instance.role,
      'location': instance.location,
      'feedbackdescription': instance.description,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
