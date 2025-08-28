import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/notification_model.dart';
import 'package:paint_lib/core/data/repositories/feedback_repository_impl.dart';
import 'package:paint_lib/core/data/repositories/franchise_repository_impl.dart';
import 'package:paint_lib/core/data/repositories/notification_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/feedback_repository.dart';
import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';
import 'package:paint_lib/core/domain/repositories/notification_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final notificationProvider = Provider<NotificationRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return NotificationRepositoryImpl(dio);
}); // Create a new instance of your repository

final notificationStateProvider =
StateNotifierProvider<NotificationNotifier, NotificationState>(
      (ref) => NotificationNotifier(
      ref.watch(notificationProvider)), // Initialize with the repository
);

class NotificationState {
  final bool isLoading;
  final List<NotificationModel>? notifications;
  final String? error;
  final int unreadCount;

  NotificationState({required this.isLoading, this.notifications, this.error,this.unreadCount = 0,});

  NotificationState copyWith(
      {bool? isLoading, List<NotificationModel>? notifications, String? error,int? unreadCount, }) {
    return NotificationState(
        isLoading: isLoading ?? this.isLoading,
        notifications: notifications ?? this.notifications,
        error: error ?? this.error , unreadCount: unreadCount ?? this.unreadCount,);
  }
}

class NotificationNotifier extends StateNotifier<NotificationState> {
  final NotificationRepository _notificationRepository;

  NotificationNotifier(this._notificationRepository)
      : super(NotificationState(isLoading: true));

  get notifications => null;

  Future<void> fetchNotification(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final notification = await _notificationRepository.fetchNotification(context,ref);
        final int unread = notifications
            ?.where((notification) => !notification.isRead)
            .length ??
            0;
        state = state.copyWith(isLoading: false, notifications: notification,unreadCount: unread);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
  void markAsRead(int index) {
    if (state.notifications != null) {
      List<NotificationModel> updatedNotifications = List.from(state.notifications!);
      updatedNotifications[index] = updatedNotifications[index].copyWith(isRead: true);

      // Recalculate unread count
      int updatedUnreadCount = state.unreadCount > 0 ? state.unreadCount - 1 : 0;


      state = state.copyWith(notifications: updatedNotifications,unreadCount: updatedUnreadCount, );
    }
  }

}
final unreadNotificationCountProvider = Provider<int>((ref) {
  final notificationState = ref.watch(notificationStateProvider);
  return notificationState.unreadCount;
});
