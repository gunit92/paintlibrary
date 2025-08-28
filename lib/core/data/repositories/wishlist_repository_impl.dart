import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/wishlist_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_wishlist.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/wishlisht_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  final DioClient _dio;
  WishlistRepositoryImpl(this._dio);

  @override
  Future<List<WishListModel>> fetchWishlist(BuildContext context,WidgetRef ref) async {
    // try {
      print("Fetching products from API: ${ApiConfig.getAllProducts}");
      final auth= ref.read(authStateProvider);

      final response = await _dio.get(context, ApiConfig.getWishlist+auth.userId.toString());

      print("API Response: $response");

      final responseModel = ResponseWishList.fromJson(response);

      print(
          "Parsed Response: ${responseModel.statusCode}, Data: ${responseModel.data}");

      if (responseModel.statusCode == 200) {
        return responseModel.data;
      } else {
        print("Failed to load products: ${responseModel.message}");
        throw Exception('Failed to load products: ${responseModel.message}');
      }
    // } catch (e) {
    //   print("Error fetching products: $e");
    //   throw Exception('Error: $e');
    // }
  }

  @override
  Future<void> addWishlist(BuildContext context, Map<String,dynamic> product) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.addWishlist,
        data: product,
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);
      print(responseModel.toJson());
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(responseModel.message.toString()),
            backgroundColor: KConstantColors.greenColor,
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  @override
  Future<void> removeWishlist(BuildContext context,WidgetRef ref,String id) async {
    try {
      final auth= ref.read(authStateProvider);

      final response = await _dio.delete(context,'${ApiConfig.removeWishlist}',data: {
      'userId':auth.userId.toString(),
      'productId':id,
      });
      // final responseModel = ServerStatus.fromJson(response);

      // if (responseModel.code == 200) {}
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }
}
