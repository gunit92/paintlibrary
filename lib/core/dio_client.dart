import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/core/data/repositories/customer_repository_impl.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../provider/auth_provider.dart';
import '../provider/token_provider.dart';
import '../utils/constants/colors.dart';
import '../utils/navigation_service.dart';
import 'api_config.dart';
//rzp_live_WXERThoNGksNTL
//ZZ9CwSwBW6hY7j4mret64fKi
class DioClient {
  final Dio _dio;

  DioClient._internal()
      : _dio = Dio(
      BaseOptions(
          baseUrl: ApiConfig.baseUrl,
          headers: ApiConfig.defaultHeaders,
        )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await TokenProvider().getToken();
        // final userId = await TokenProvider().getUserId();
        print(token);
        print(options.path);
        print(options.path.contains('/otp'));
        print(options.path.contains('/generate-otp'));
        if (token != null) {
          if (!options.path.contains('/generate-otp') &&
              !options.path.contains('/verifyOtp')) {
            print("inside the token");
            print(token);
            options.headers["Authorization"] = "Bearer $token";
            print("Final Headers before request: ${options.headers}");
            _dio.options.headers["authorization"] = "Bearer $token"; // Global Header
            options.headers["authorization"] = "Bearer $token"; // Per-Request Header

            options.copyWith(headers: {'authorization':"Bearer "+token});
            // options.headers["user_id"] = "$userId";
            // options.headers["type"] = "$token";
          }
          print(options.headers);
          print("Final Headers: ${options.headers}");
          print("Final URL: ${options.uri}");
          // else {
          //   throw Exception('Token is not available');
          // }
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        print(response);
        print(response.extra);
        print(response.data);
        print(response.headers);
        print(response.requestOptions);
        print("on response");

        // Handle response data
        return handler.next(response);
      },
      onError: (DioException e, handler) async {
        print("on error");
        print(e);
        print(e.error);
        print(e.message);
        print(e.response);
        print(e.requestOptions);
        print(e.type);
        if(e.response!.statusCode==707){
          print("in statusCode");
          final prefs = await SharedPreferences.getInstance();
          TokenProvider().removeToken();
          var type=prefs.getString('user_type');
          print(type);
          await prefs.setBool('isAuthenticated', false);
          await prefs.setString('user_type', '');
          await prefs.setString('user_id', '');
          prefs.remove("user_type");
          prefs.remove("isAuthenticated");
          prefs.remove("user_id");
          prefs.clear();
          if(type!="admin"){
            print(AppRouteAdmin.homepage.name);
            NavigationService.navigateTo(AppRouteAdmin.homepage.name);
          }
          else{
            print(AppRouteAdmin.adminLogin.name);
            NavigationService.navigateTo(AppRouteAdmin.adminLogin.name);
          }
        }
        // Handle error
        // return handler.next(e);
      },
    ));
  }

  static final DioClient _instance = DioClient._internal();
  factory DioClient() {
    return _instance;
  }
    Future<dynamic> get(BuildContext context, String path,
      {Map<String, dynamic>? queryParameters, dynamic data}) async {
    print(path);
    try {
      print("Final Headers before request: ${_dio.options.headers}");
      final token = await TokenProvider().getToken();

      final response = await _dio.get(path, queryParameters: queryParameters,options: Options(headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json"
      }),);
      print(response);
      return response.data;
    } on DioException catch (e) {
      print(e);
      if (e.response!=null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${e.response!.data['message'].toString()}'),
            backgroundColor: KConstantColors.primaryColor,
          ),
        );


      }
      return e.response!.data;
    }
  }

  Future<dynamic> post(BuildContext context, String path,
      {dynamic data, Map<String, dynamic>? queryParameters}) async {
    print(path);
    print(queryParameters);
    print(data);

    try {
      final response =
          await _dio.post(path, queryParameters: queryParameters, data: data);
      return response.data;
    } on DioException catch (e) {
      print("exception");
      print(e);

      if (path.contains("generate-otp")) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login: ${e.response!.data['message'].toString()}'),
            backgroundColor: KConstantColors.greenColor,
          ),
        );

        return e.response!.data;
      } else {
        print(e.response);

        if(e.response != null){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${e.response!.data['message']}'),
              backgroundColor: KConstantColors.darkRedColor,
            ),
          );
        }
        // throw Exception(
        //     'Failed to post data: ${e.response?.statusCode} ${e.response?.statusMessage}${e.response?.data}${e.response?.realUri}');
      }
    }
  }

  Future<dynamic> put(BuildContext context, String path, {dynamic data}) async {
    try {
      print(path);
      print(data);
      final response = await _dio.put(path, data: data);
      if (response.data['status_code'] == 200) {
        print(response);
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        //
        // //   ScaffoldMessenger.of(context).showSnackBar(
        // //   SnackBar(
        // //     content: Text(response.data['message'].toString()),
        // //     backgroundColor: KConstantColors.greenColor,
        // //   ),
        // // );
        // });
      }
      return response.data;
    } on DioException catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${e.response!.data['status']['message'].toString()}'),
          backgroundColor: KConstantColors.primaryColor,
        ),
      );
      throw Exception('Failed to update data: ${e.response?.statusCode}');
    }
  }

  Future<void> delete(BuildContext context, String path,{dynamic data}) async {
    try {
      print(data);
      final response = await _dio.delete(path,data: data);
      if (response.data['status_code'] == 200) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Fluttertoast.showToast(msg: response.data['message'].toString(),backgroundColor: KConstantColors.greenColor);
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(
          //     content: Text(response.data['message'].toString()),
          //     backgroundColor: KConstantColors.greenColor,
          //   ),
          // );
        });
      }
    } on DioException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${e.response!.data['message'].toString()}'),
          backgroundColor: KConstantColors.primaryColor,
        ),
      );
      throw Exception('Failed to delete data: ${e.response?.statusCode}');
    }
  }
}
