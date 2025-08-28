import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';

abstract class SubscriptionRepository {
  Future<List<SubscriptionModel>> fetchSubscription(BuildContext context);
  Future<List<SubscriptionModel>> fetchSubscriptionHistory(BuildContext context,WidgetRef ref);
  Future<SubscriptionModel?> fetchMyPlan(BuildContext context,WidgetRef ref);
  Future<List<SubscriptionModel>> fetchActiveSubscription(BuildContext context);
  Future<List<SubscriptionModel>> fetchActiveByLocationSubscription(BuildContext context,WidgetRef ref);
  Future<List<SubscriptionModel>> fetchSubscribedUsers(BuildContext context);
  Future<void> immediateSubscription(BuildContext context,WidgetRef ref, String customerId);
  Future<void> toggleSubscription(BuildContext context,String id, bool status);
  Future<void> addSubscription(
      BuildContext context,
      String name,
      List<String> location,
      int duration,
      int deposit,
      int registrationAmount,
      int planAmount,
      int paintingCount,
      String description
  );
  Future<void> updateSubscription(
      BuildContext context,
      String id,
      String name,
      List<String> location,
      int duration,
      int deposit,
      int registrationAmount,
      int planAmount,
      int paintingCount,
      String description);
}
