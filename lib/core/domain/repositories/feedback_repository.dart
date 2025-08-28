import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/feedback_model.dart';

abstract class FeedbackRepository {
  Future<List<FeedbackModel>> fetchFeedback(BuildContext context);
  Future<void> addFranchiseFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      );
  Future<void> addDeliveryFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      );
  Future<void> addCustomerFeedback(
      BuildContext context,
      WidgetRef ref,
      String feedbackDescription
      );
}