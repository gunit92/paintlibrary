import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

part 'response_user.g.dart';

@JsonSerializable()

class  ResponseUser {
  @JsonKey(name:'status_code')
  final int? statusCode;
  
  @JsonKey(name:'message')
  final String? message;
  
  @JsonKey(name:'data')
  final FranchiseModel data;

  ResponseUser({
    this.statusCode,
    this.message,
    required this.data
  });

  factory ResponseUser.fromJson(Map<String,dynamic> json) =>
  _$ResponseUserFromJson(json);

  Map<String,dynamic> toJson() => 
  _$ResponseUserToJson(this);
}


