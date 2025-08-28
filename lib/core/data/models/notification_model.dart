import 'package:json_annotation/json_annotation.dart';

part 'notification_model.g.dart'; // Required for code generation

@JsonSerializable()
class NotificationModel {
  @JsonKey(name: '_id')
  final String id;
  final String userType;
  final String userId;
  final String subject;
  final String title;
  final String body;
  final String action;
  final String subjectId;
  final String status;
  final String? reason;
  final String creatorName;
  final DateTime createdAt;
  final String? routeName;
  final Map<String, dynamic>? routeArgs;
  bool isRead;



  NotificationModel({
    required this.id,
    required this.userType,
    required this.userId,
    required this.subject,
    required this.title,
    required this.body,
    required this.action,
    required this.subjectId,
    required this.status,
    this.reason,
    required this.creatorName,
    required this.createdAt,
    this.routeName,
    this.routeArgs,
    this.isRead = false,


  });

  // Factory constructor for creating a new instance from a map
  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);

  // Method to convert an instance to a map
  Map<String, dynamic> toJson() => _$NotificationModelToJson(this);
  NotificationModel copyWith({bool? isRead}) {
    return NotificationModel(
      id: id,
      userType: userType,
      userId: userId,
      subject: subject,
      title: title,
      body: body,
      action: action,
      subjectId: subjectId,
      status: status,
      reason: reason,
      creatorName: creatorName,
      createdAt: createdAt,
      routeName: routeName,
      routeArgs: routeArgs,
      isRead: isRead ?? this.isRead, // ✅ Keep existing value if not changed
    );
  }
}




