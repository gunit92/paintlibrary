import 'package:json_annotation/json_annotation.dart';

part 'server_status.g.dart';

@JsonSerializable()
class ServerStatus {
  final String? message;
  @JsonKey(name: "_id")
  final String? id;
  final String? token;
  @JsonKey(name: "status_code")
  final int code;
  @JsonKey(name: "profile_complete")
  final bool? profileComplete;
  final String? error;
  @JsonKey(name: "adhar_card_path")
  String? adharPath;
  final dynamic data;


  ServerStatus(this.message, this.code, this.error, this.data, this.profileComplete, this.id, this.token);

  factory ServerStatus.fromJson(Map<String, dynamic> json) =>
      _$ServerStatusFromJson(json);

  Map<String, dynamic> toJson() => _$ServerStatusToJson(this);
}
