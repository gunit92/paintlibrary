import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';

part 'response_franchise.g.dart';

@JsonSerializable()

class  ResponseFranchise {
  @JsonKey(name:'status_code')
  final int? statusCode;
  
  @JsonKey(name:'message')
  final String? message;
  
  @JsonKey(name:'data')
  final List<FranchiseModel>? data;

  ResponseFranchise({
    this.statusCode,
    this.message,
    this.data
  });

  factory ResponseFranchise.fromJson(Map<String,dynamic> json) => 
  _$ResponseFranchiseFromJson(json);

  Map<String,dynamic> toJson() => 
  _$ResponseFranchiseToJson(this);
}


