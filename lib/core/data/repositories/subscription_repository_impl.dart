import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_my_subscription.dart';
import 'package:paint_lib/core/data/models/wrapper/response_subscription.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/subscription_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository{
  final DioClient _dio;
  SubscriptionRepositoryImpl(this._dio);

  @override
  Future<List<SubscriptionModel>> fetchSubscription(BuildContext context) async {
    // try {
      final response = await _dio.get(context, ApiConfig.getSubscriptionList);
      print(response);
      final responseModel = SubscriptionResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<List<SubscriptionModel>> fetchSubscriptionHistory(BuildContext context,WidgetRef ref) async {
    // try {
    final authState = ref.read(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.getSubscriptionHistory}$id");
    print(response);
    final responseModel = SubscriptionResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data;
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future <SubscriptionModel?> fetchMyPlan(BuildContext context,WidgetRef ref) async {
    // try {
    final authState = ref.read(authStateProvider);
    String id=authState.userId??'';
    print("---------->this is fetch my plan impl"+id.toString());
    final response = await _dio.get(context, "${ApiConfig.getMyPlan}$id");
    // print(response);
    final responseModel = MySubscriptionResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data;
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<List<SubscriptionModel>> fetchActiveSubscription(BuildContext context) async {
    // try {
    final response = await _dio.get(context, ApiConfig.getActiveSubscriptionList);
    print(response);
    final responseModel = SubscriptionResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data;
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<List<SubscriptionModel>> fetchActiveByLocationSubscription(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.read(authStateProvider);
      String id=authState.userId??'';

      print("This is active location impl");
      final response = await _dio.get(context, "${ApiConfig.getActiveByLocationSubscriptionList}$id");
      print(response);
      final responseModel = SubscriptionResponse.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
      } catch (e) {
      return [];
        // throw Exception('Error: $e');
      }
  }

  @override
  Future<List<SubscriptionModel>> fetchSubscribedUsers(BuildContext context) async {
    // try {
    final response = await _dio.get(context, ApiConfig.getSubscribedUserList,);
    print(response);
    final responseModel = SubscriptionResponse.fromJson(response);

    if (responseModel.statusCode == 200) {
      return responseModel.data;
    } else {
      throw Exception('Failed to load categories: ${responseModel.message}');
    }
    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<void> immediateSubscription(
      BuildContext context,
      WidgetRef ref,
      String customerId,) async {
    try {
      final response = await _dio.post(context, ApiConfig.startNewSubscription,data: {
        "userId" : customerId
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> toggleSubscription(BuildContext context, String id, bool status) async {
    try {
      final response = await _dio.put(
          context, "${ApiConfig.toggleSubscriptionList}$id",
          data: {'status': status});
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to change the status: $e');
    }
  }

  @override
  Future<void> addSubscription(
      BuildContext context,
      String name,
      List<String> location,
      int duration,
      int deposit,
      int registrationAmount,
      int planAmount,
      int paintingCount,
      String description) async {
    try {
      final response = await _dio.post(context, ApiConfig.createSubscription,data: {
        "planName" : name,
        "planDuration":duration,
        "rentAmount":planAmount,
        "depositAmount":deposit,
        "registrationAmount":registrationAmount,
        "paintingCount":paintingCount,
        "location":location,
        "description":description
      });
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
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
      String description,
      ) async {
    // try {
      final response = await _dio
          .put(context, "${ApiConfig.updateSubscription}$id",data: {
        'planName': name,
        'planDuration': duration,
        'rentAmount': planAmount,
        'depositAmount': deposit,
        'registrationAmount': registrationAmount,
        'paintingCount': paintingCount,
        'location': location,
        'description': description
      });
      // final responseModel = ServerStatus.fromJson(response);
      // if (responseModel.code == 200) {}
      print("---------------------------------> update <-----------------"+response);
    // } catch (e) {
    //   throw Exception('Failed to update Location: $e');
    // }
  }
}
