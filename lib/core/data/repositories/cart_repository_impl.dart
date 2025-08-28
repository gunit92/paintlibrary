import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/cart_model.dart';
import 'package:paint_lib/core/data/models/cart_order_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_cart.dart';
import 'package:paint_lib/core/data/models/wrapper/response_cart_order_details.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/cart_repository.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';

class CartRepositoryImpl implements CartRepository {
  final DioClient _dio;
  CartRepositoryImpl(this._dio);

  @override
  Future<CartModel> fetchCart(BuildContext context,WidgetRef ref) async {
    // try {
      print("Fetching products from API: ${ApiConfig.getCart}");
      final auth= ref.read(authStateProvider);

      final response = await _dio.get(context, ApiConfig.getCart+auth.userId.toString());

      print("API Response: $response");

      final responseModel = ResponseCart.fromJson(response);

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
  Future<void> addToCart(BuildContext context, Map<String,dynamic> product) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.addToCart,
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
  Future<void> removeCart(BuildContext context,WidgetRef ref,String id) async {
    try {
      final auth= ref.read(authStateProvider);

      final response = await _dio.delete(context,'${ApiConfig.removeCart}',data: {
      'userId':auth.userId.toString(),
        'productId':id
      });
      // final responseModel = ServerStatus.fromJson(response);

      // if (responseModel.code == 200) {}
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  @override
  Future<CartOrderModel?> orderDetailsFromCart(BuildContext context, String id) async {
    // try {
      final response = await _dio.get(context,'${ApiConfig.cartOrderDetails}${id}');
      print("---------------response order cart 111111--------");
      print(response);
      final responseModel = ResponseCartOrderDetails.fromJson(response);

      print("---------------response order cart--------");
      print(response);
      // print(responseModel.data?.orderTotal);


      if (responseModel.statusCode == 200) {

        return responseModel.data;

      }else{
        print("Failed to load products: ${responseModel.message}");
        Fluttertoast.showToast(
          msg: responseModel.message.toString(),
          toastLength: Toast.LENGTH_LONG,
          timeInSecForIosWeb: 3,
        );
      }
      return null;

    // } catch (e) {
    //   throw Exception('Failed to update product: $e');
    // }
  }

  @override
  Future<void> placeOrderCart(BuildContext context, String id) async {
    try {
      final response = await _dio.post(context,'${ApiConfig.placeOrderCart}',
          data:{
        'userId':id
      });
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200 && responseModel.data != null) {
        Fluttertoast.showToast(
          msg: responseModel.message.toString(),
          toastLength: Toast.LENGTH_LONG,
          timeInSecForIosWeb: 3,
        );
      }else if(responseModel.data == null){
        Fluttertoast.showToast(
            msg: responseModel.message.toString(),
            toastLength: Toast.LENGTH_LONG,
            timeInSecForIosWeb: 3,
        );
      }

    } catch (e) {
      throw Exception('Failed to update product: $e');
    }

  }

}
