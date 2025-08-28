import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/support_request_model.dart';

abstract class SupportRequestRepository {
  Future<List<SupportRequestModel>> fetchSupportRequest(BuildContext context);
  Future<void> addSupportRequest(
      BuildContext context,
      WidgetRef ref,
      String name,
      String userType,
      String email,
      String mobilenumber,
      String feedbackdescription
      );
}