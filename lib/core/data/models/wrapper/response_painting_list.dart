import 'package:json_annotation/json_annotation.dart';

import '../add_painting_model.dart';

part 'response_painting_list.g.dart';

@JsonSerializable()
class ResponsePaintingList {

  @JsonKey(name: 'status_code')
  final int? statusCode;
  final String? message;
  final List<PaintingModel>? data;

  ResponsePaintingList({this.statusCode, this.message, this.data});

  factory ResponsePaintingList.fromJson(Map<String, dynamic> json) =>
      _$ResponsePaintingListFromJson(json);
  Map<String, dynamic> toJson() => _$ResponsePaintingListToJson(this);
}
