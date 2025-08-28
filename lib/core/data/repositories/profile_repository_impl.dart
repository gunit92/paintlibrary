import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_user.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/profile_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

import '../../../router/admin_routes.dart';

class ProfileRepostitoryImpl implements ProfileRepository{
  final DioClient _dio;
  ProfileRepostitoryImpl(this._dio);

  @override
  Future <FranchiseModel> fetchFranchiseProfile(BuildContext context,WidgetRef ref) async {
    // try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.franchiseProfile}$id");
      print(response);
      final responseModel =
      ResponseUser.fromJson(response);

      if (responseModel.statusCode == 200) {
        if(responseModel.data.status == 2){
          showDialog(context: context,barrierDismissible: false ,builder: (BuildContext context) {
            return AlertDialog(
              content: SizedBox(
                child: Text("Your account has been suspended, contact to admin for activation"),
              ),
              actions: [
                ElevatedButton(
                    onPressed: (){
                      ref.read(authStateProvider).signOut();
                    },
                    child: Text("OK")
                )
              ],
            );
          },);
        }
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future <FranchiseModel?> fetchCustomerProfile(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.customerProfile}$id");
      print(response);
      final responseModel =
      ResponseUser.fromJson(response);

      if (responseModel.statusCode == 200) {
        if(responseModel.data.status==2){
          authState.signOut();
        }
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      ref.read(authStateProvider.notifier).signOut();
      context.pushNamed(AppRouteAdmin.homepage.name);
      // throw Exception('Error: $e');
    }
  }

  @override
  Future <FranchiseModel> fetchDeliveryProfile(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.deliveryProfile}$id");
      print(response);
      final responseModel =
      ResponseUser.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> updateCustomer({
    required WidgetRef ref,
    required String firstName,
    required String lastName,
    required String address,
    required String location,
    required String mobNo,
    required BuildContext context,
  }) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.put(
        context,
        "https://api.paintlib.in/api/auth/customer/update/details/request/$id",
        data: {
          "firstName": firstName,
          "lastName": lastName,
          "address": address,
          "location": location,
          "mobNo": mobNo,
        },
      );

      final responseModel = ResponseUser.fromJson(response);
      if (responseModel.statusCode != 200) {
        throw Exception('Failed to update customer profile: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error updating customer profile: $e');
    }
  }
}