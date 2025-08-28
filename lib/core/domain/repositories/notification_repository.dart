import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/notification_model.dart';

abstract class NotificationRepository {
  Future<List<NotificationModel>> fetchNotification(BuildContext context,WidgetRef ref);
}