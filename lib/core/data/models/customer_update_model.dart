import 'package:json_annotation/json_annotation.dart';

part 'customer_update_model.g.dart'; // This will be generated automatically

@JsonSerializable(explicitToJson: true)
class CustomerUpdateModel{
  @JsonKey(name: '_id')
  String? id;
  String? customer_Id;
  String? custId;
  String? type;
  String? newFirstName;
  String? newLastName;
  String? newPhone;
  String? newAddress;
  int? status;

  CustomerUpdateModel({
    this.id,
    this.customer_Id,
    this.custId,
    this.type,
    this.newFirstName,
    this.newLastName,
    this.newPhone,
    this.newAddress,
    this.status,
  });

  factory CustomerUpdateModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerUpdateModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerUpdateModelToJson(this);
}