import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/data/models/dashboard_model.dart';
import 'package:paint_lib/core/data/repositories/dashboard_repository_impl.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/dashboard_repository.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final dashboardProvider = Provider<DashboardRepositoryImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return DashboardRepositoryImpl(dio);
}); // Create a new instance of your repository

final dashboardStateProvider =
StateNotifierProvider<DashboardNotifier, DashboardState>(
      (ref) => DashboardNotifier(
      ref.watch(dashboardProvider)), // Initialize with the repository
);

class DashboardState {
  final bool isLoading;
  final List<DashboardModel>? dashboards;
  final String? error;

  DashboardState({required this.isLoading, this.dashboards, this.error});

  DashboardState copyWith(
      {bool? isLoading, List<DashboardModel>? dashboards, String? error}) {
    return DashboardState(
        isLoading: isLoading ?? this.isLoading,
        dashboards: dashboards ?? this.dashboards,
        error: error ?? this.error);
  }
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  final DashboardRepository _dashboardRepository;

  DashboardNotifier(this._dashboardRepository)
      : super(DashboardState(isLoading: true));

  Future<void> fetchAdminDashboard(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final dashboard = await _dashboardRepository.fetchAdminDashboard(context,ref);
        state = state.copyWith(isLoading: false, dashboards: dashboard);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchFranchiseDashboard(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final dashboard = await _dashboardRepository.fetchFranchiseDashboard(context,ref);
        state = state.copyWith(isLoading: false, dashboards: dashboard);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> fetchDeliveryDashboard(BuildContext context,WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final dashboard = await _dashboardRepository.fetchDeliveryDashboard(context,ref);
        state = state.copyWith(isLoading: false, dashboards: dashboard);
      });
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
