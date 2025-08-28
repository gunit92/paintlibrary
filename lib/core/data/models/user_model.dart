import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
   String? name;
   String? username;
  final String? email;

  @JsonKey(name: 'mobNo')
  final String? mobileNumber;
   String? token;
   String? otp;

  @JsonKey(name: 'firstName')
  final String? firstName;

  @JsonKey(name: 'lastName')
  final String? lastName;

  @JsonKey(name: 'address')
  final String? address;

  @JsonKey(name: 'location')
  final String? location;

  @JsonKey(name: 'acceptTerms')
   String? acceptTerms;


  UserModel( this.mobileNumber, this.firstName, this.lastName, this.address,  this.email, this.location);

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

}
