// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      json['mobNo'] as String?,
      json['firstName'] as String?,
      json['lastName'] as String?,
      json['address'] as String?,
      json['email'] as String?,
      json['location'] as String?,
    )
      ..name = json['name'] as String?
      ..username = json['username'] as String?
      ..token = json['token'] as String?
      ..otp = json['otp'] as String?
      ..acceptTerms = json['acceptTerms'] as String?;

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'name': instance.name,
      'username': instance.username,
      'email': instance.email,
      'mobNo': instance.mobileNumber,
      'token': instance.token,
      'otp': instance.otp,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'address': instance.address,
      'location': instance.location,
      'acceptTerms': instance.acceptTerms,
    };
