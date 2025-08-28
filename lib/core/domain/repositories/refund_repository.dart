import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/refund_model.dart';

abstract class RefundRepository {
  Future<List<RefundModel>> fetchRefunds(BuildContext context,WidgetRef ref, String id);
  Future<void> refundDeposits(BuildContext context,WidgetRef ref, String customerId, String type, String amount, String reason);
}