import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/dashboard_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_dashboard.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/dashboard_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

import '../../../router/admin_routes.dart';

class DashboardRepositoryImpl implements DashboardRepository{
  final DioClient _dio;
  DashboardRepositoryImpl(this._dio);

  @override
  Future<List<DashboardModel>> fetchAdminDashboard(BuildContext context,WidgetRef ref) async {
    try {
      final response = await _dio.get(context, ApiConfig.getAdminDashboard);
      print(response);
      final responseModel = DashboardResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      ref.read(authStateProvider.notifier).signOut();
      context.pushNamed(AppRouteAdmin.adminLogin.name);
      return [];
      // throw Exception('Error: $e');
    }
  }

  @override
  Future<List<DashboardModel>> fetchFranchiseDashboard(BuildContext context, WidgetRef ref) async {
     try {
    final authState = ref.watch(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.getFranchiseDashboard}$id");
    print(response);
    final responseModel = DashboardResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
     } catch (e) {
       ref.read(authStateProvider.notifier).signOut();
       context.pushNamed(AppRouteAdmin.homepage.name);
       return [];
       //   throw Exception('Error: $e');
     }
  }

  @override
  Future<List<DashboardModel>> fetchDeliveryDashboard(BuildContext context, WidgetRef ref) async {
    try {
    final authState = ref.watch(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.getDeliveryDashboard}$id");
    print(response);
    final responseModel = DashboardResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
     } catch (e) {
      ref.read(authStateProvider.notifier).signOut();
      context.pushNamed(AppRouteAdmin.homepage.name);
      return [];
    //   throw Exception('Error: $e');
     }
  }
}
