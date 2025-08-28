import 'package:json_annotation/json_annotation.dart';

part 'response_login.g.dart';

@JsonSerializable()
class ResponseLogin {
  final bool isExisting;
  final String token;
  final dynamic user;

  ResponseLogin({
    required this.token,
    required this.isExisting,
    this.user,
  });

  factory ResponseLogin.fromJson(Map<String, dynamic> json) =>
      _$ResponseLoginFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseLoginToJson(this);
}
