import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_category.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final DioClient _dio;
  CategoryRepositoryImpl(this._dio);

  @override
  Future<void> addCategory(String name, BuildContext context) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.createCategory,
        data: {'category_name': name},
      );
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to generate OTP: $e');
    }
  }

  @override
  Future<List<CategoryModel>> fetchCategories(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getAllCategory);
      print(response);
      final responseModel =
          ResponseCategory.fromJson(response); // Access response.data

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? []; // Return the category model
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<List<CategoryModel>> fetchActiveCategories(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getAllActiveCategory);
      print(response);
      final responseModel =
      ResponseCategory.fromJson(response); // Access response.data

      if (responseModel.statusCode == 200) {
        return responseModel.data ?? []; // Return the category model
      } else {
        throw Exception('Failed to load categories: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Future<void> updateCategory(
      String id, String newName, BuildContext context) async {
    try {
      final response = await _dio.put(
        context,
        '${ApiConfig.updateCategory}/$id',
        data: {'category_name': newName},
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      print("after response parse");
      if (responseModel.code == 200) {
        print("in success");
      }
    } catch (e) {
      throw Exception('Failed to update category: $e');
    }
  }

  @override
  Future<void> toggleStatus(
      String id, bool status, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.put(
        context,
        '${ApiConfig.statusCategory}/$id',
        data: {'status': status},
      );

      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        print("in success");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
      } else {
        throw Exception('Failed to update status: ${responseModel.message}');
      }
    } catch (e) {
      throw Exception('Failed to toggle category status: $e');
    }
  }

  @override
  Future<List<CategoryModel>> searchCategories(
    String name,
    BuildContext context,
  ) async {
    // try {
    print(name);
    final response = await _dio.get(context, ApiConfig.searchCategories,
        queryParameters: {"searchValue": name});
    final responseModel = ResponseCategory.fromJson(response);
    if (responseModel.statusCode == 200) {
      log("^_^ RESPONSE FOR SEARCH QUERY ^_^");
      print(name);
      print(response);

      return responseModel.data ?? [];
    } else {
      print(response);
      throw Exception(
          ':( Failed TO SEARCH CATEGORIES :( ${responseModel.message}');
    }
    // } catch (e) {
    //   throw Exception(e);
    // }
  }
}
