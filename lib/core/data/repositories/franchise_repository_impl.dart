import 'package:flutter/material.dart';
import 'package:flutter_riverpod/src/consumer.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/more_details_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_franchise.dart';
import 'package:paint_lib/core/data/models/wrapper/response_more_detail.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/franchise_repository.dart';

class FranchiseRepositoryImpl implements FranchiseRepository {
  final DioClient _dio;
  FranchiseRepositoryImpl(this._dio);

  @override
  Future<List<FranchiseModel>> fetchFranchise(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.fetchFranchise);
      print(response);
      final responseModel = ResponseFranchise.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<FranchiseModel>> fetchActiveFranchise(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getActiveFranchiseList);
      print(response);
      final responseModel = ResponseFranchise.fromJson(response);

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? [];
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> toggleFranchise(
      BuildContext context, String id, int status) async {
    try {
      final response = await _dio.put(
          context, '${ApiConfig.toggleFranchise}$id',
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
  Future<void> updateFranchise(
    String id,
    String newFirstName,
    String newLastName,
    String newEmail,
    String newMobileNumber,
    String newAddress,
    String newLocation,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      final response = await _dio.put(
        context,
        '${ApiConfig.updateFranchiseOwner}$id',
        data: {
          'firstName': newFirstName,
          'lastName': newLastName,
          'email': newEmail,
          'mobNo': newMobileNumber,
          'address': newAddress,
          'location': newLocation,
        },
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);
      print(responseModel);
      if (responseModel.code == 200) {
        print("In Success");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Future<List<FranchiseModel>> searchFranchise(
      BuildContext context, String name) async {
    final response = await _dio.get(context, ApiConfig.searchFranchise,
        queryParameters: {"searchValue": name});
    final responseModel = ResponseFranchise.fromJson(response);
    if (responseModel.statusCode == 200) {
      return responseModel.data ?? [];
    } else {
      throw Exception(responseModel.message);
    }
  }

  @override
  Future<MoreDetailsModel?> fetchFranchiseMoreDetails(BuildContext context,String id) async {
    // try {
      // final authState = ref.watch(authStateProvider);
      // String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.fetchFranchiseMoreDetail}$id");
      print(response);
      final responseModel = MoreDetailResponse.fromJson(response);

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
  Future<void> addFranchiseMoreDetails(
      BuildContext context,
      String id,
      MoreDetailsModel moreDetailsModel
      ) async {
    try {
      final response = await _dio.post(context, "${ApiConfig.addFranchiseMoreDetail}",data:
      moreDetailsModel.toJson()
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: "Submitted Successfully",
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        );
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
