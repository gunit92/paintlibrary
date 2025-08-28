import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/wrapper/orders_details_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_all_orders.dart';
import 'package:paint_lib/core/data/models/wrapper/response_order_details.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/orders_repository.dart';
import 'package:paint_lib/modules/order/order_details.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';

class OrdersRepositoryImpl implements OrdersRepository{
  final DioClient _dio;
  OrdersRepositoryImpl(this._dio);

  @override
  Future<List<OrdersModel>> fetchOrders(BuildContext context) async {
    try {
      final response = await _dio.get(context, ApiConfig.getOrdersList);
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> myOrders(BuildContext context,WidgetRef ref) async {
    // try {
      var auth=ref.read(authStateProvider);
      final response = await _dio.get(context,"${ApiConfig.myOrders}${auth.userId}");
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> fetchReturnedOrders(BuildContext context) async {
    // try {
      final response = await _dio.get(context, ApiConfig.getReturnedOrdersList);
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<void> submitDeliveryBoy(
      BuildContext context,
      String franchise_id,
      String delivery_id,
      String order_id,
      String pickup_location,
      ) async {
    try {
      final response = await _dio.post(context, "${ApiConfig.submitDeliveryBoy}$order_id",data: {
        "deliveryBoyId" : delivery_id,
        "franchiseOwnerId" : franchise_id,
        "pickupLocation" : pickup_location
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
  Future<List<OrdersModel>> fetchFranchiseOrders(BuildContext context,WidgetRef ref) async {
    // try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getFranchiseOrdersList}$id");
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> fetchFranchiseReturnedOrders(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getFranchiseReturnedOrdersList}$id");
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> fetchDeliveryReturnedOrders(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getDeliveryReturnedOrdersList}$id");
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> fetchDeliveryDeliveredOrders(BuildContext context,WidgetRef ref) async {
    try {
      final authState = ref.watch(authStateProvider);
      String id=authState.userId??'';
      final response = await _dio.get(context, "${ApiConfig.getDeliveryDeliveredOrdersList}$id");
      print(response);
      final responseModel = OrdersResponse.fromJson(response);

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
  Future<List<OrdersModel>> fetchDeliveryOrders(BuildContext context,WidgetRef ref) async {
    // try {
    final authState = ref.watch(authStateProvider);
    String id=authState.userId??'';
    final response = await _dio.get(context, "${ApiConfig.getDeliveryOrdersList}$id");
    print(id);
    print(response);
    final responseModel = OrdersResponse.fromJson(response);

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
  Future<void> toggleOrders(BuildContext context, String id, bool status) async {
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
  Future<OrdersDetailsModel?> getSingleOrderDetails(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate) async {
    try {
      final response = await _dio.post(
          context, "${ApiConfig.getsingleorderdetails}$id",
          data: {
            'productId': productId,
            'quantity':quantity,
            'rentalPeriod':rentalPeriod,
            'bookingDate':bookingDate
          });
      final responseModel = ResponseOrderDetails.fromJson(response);

      if (responseModel.statusCode == 200 && responseModel.data != null) {
        Fluttertoast.showToast(msg: responseModel.message);
        if (ResponsiveBreakpoints.of(context)
            .equals(DESKTOP)) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                  shape: RoundedRectangleBorder(),
                  contentPadding:
                  EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10),
                  insetPadding: EdgeInsets.symmetric(
                      horizontal: 0, vertical: 0),
                  alignment: Alignment.centerRight,
                  content: OrderDetails());
            },
          );
        } else {
          context.pushNamed(AppRouteCustomer.orderDetails.name);
        }
        return responseModel.data;
      }
      else{
        Fluttertoast.showToast(msg: responseModel.message);
        return null;
      }
    } catch (e) {
      print(e.toString());
      throw Exception('Failed to change the status: $e');
    }
  }

  Future<void> placeSingleOrder(BuildContext context,String id,String productId,String quantity,String rentalPeriod,String bookingDate) async {
    try {
      final response = await _dio.post(
          context, "${ApiConfig.placeSingleOrder}",
          data: {
            'userId': id,
            'productId': productId,
            'quantity':quantity,
            'rentalPeriod':int.parse(rentalPeriod),
            'bookingDate':bookingDate
          });
      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        Navigator.pop(context);
      }
      else
        return null;
    } catch (e) {
      print(e.toString());
      throw Exception('Failed to change the status: $e');
    }
  }
  Future<void> postRating(BuildContext context, String productId, int rating, String review, WidgetRef ref) async {
    try {
      var id = ref.read(authStateProvider.notifier).userId;
      final response = await _dio.post(
        context,
        "${ApiConfig.addRating}",
        data: {
          'customerId': id,
          'productId': productId,
          'rating': rating,
          'review': review,
        },
      );

      final responseModel = ServerStatus.fromJson(response);

      if (responseModel.code == 200) {
        Fluttertoast.showToast(
          msg: responseModel.message.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.green,
          textColor: Colors.white,
          fontSize: 16.0,
          timeInSecForIosWeb: 3,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.error}'),
          ),
        );
      }
    } catch (e) {
      print(e.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to post rating: $e'),
          ),
        );
      }
    }
  }
}
