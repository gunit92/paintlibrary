import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/dashboard_model.dart';

abstract class DashboardRepository {
  Future<List<DashboardModel>> fetchAdminDashboard(BuildContext context,WidgetRef ref);
  Future<List<DashboardModel>> fetchFranchiseDashboard(BuildContext context,WidgetRef ref);
  Future<List<DashboardModel>> fetchDeliveryDashboard(BuildContext context,WidgetRef ref);
}