import 'package:json_annotation/json_annotation.dart';
import 'package:paint_lib/core/data/models/customer_update_model.dart';

part 'response_customer_update.g.dart';

@JsonSerializable()

class  ResponseCustomerUpdate {
  @JsonKey(name:'status_code')
  final int? statusCode;
  
  @JsonKey(name:'message')
  final String? message;
  
  @JsonKey(name:'data')
  final List<CustomerUpdateModel>? data;

  ResponseCustomerUpdate({
    this.statusCode,
    this.message,
    this.data
  });

  factory ResponseCustomerUpdate.fromJson(Map<String,dynamic> json) =>
  _$ResponseCustomerUpdateFromJson(json);

  Map<String,dynamic> toJson() => 
  _$ResponseCustomerUpdateToJson(this);
}


