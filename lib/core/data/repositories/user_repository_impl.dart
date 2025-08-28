import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/user_model.dart';
import 'package:paint_lib/core/data/models/wrapper/server_status.dart';
import 'package:paint_lib/core/dio_client.dart';
import 'package:paint_lib/core/domain/repositories/user_repository.dart';
import 'package:paint_lib/modules/auth/admin/activity_admin_otp.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_otp.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_signup.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_signup.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_signup.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/timer_provider.dart';
import 'package:paint_lib/provider/token_provider.dart';
import 'package:paint_lib/provider/user_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:http/http.dart' as http;

class UserRepositoryImpl implements UserRepository {
  final DioClient _dio;
  UserRepositoryImpl(this._dio);

  @override
  Future<void> adminLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.login,
        data: {'email': email, 'otp': otp},
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        if (otp.trim().isEmpty) {
          if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  insetPadding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                  content: SizedBox(width: 400, child: ActivityAdminOtp()),
                );
              },
            );
          } else {
            context.pushNamed(AppRouteAdmin.adminOtp.name);
          }
        }
        else {
          ref.read(timerProvider.notifier).stopTimer();
          final authState = ref.watch(authStateProvider);
          final emailProvider = ref.watch(authEmailProvider);
          authState.signIn("admin");
          String id = responseModel.id.toString();
          emailProvider.id = id;
          authState.setUserId(id);
          TokenProvider().setToken(responseModel.token.toString());
          context.pushNamed(AppRouteAdmin.adminDashboard.name);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.error}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to generate OTP: $e');
    }
  }

  @override
  Future<void> franchiseLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    try {
      print("--------------------> this is franchiseLogin function ");
      final response = await _dio.post(
        context,
        ApiConfig.franchiseSignup,
        data: {'email': email, 'otp': otp},
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      print('RESPONSE MODEL: ${responseModel.toJson()}');

      // Use a callback to access the context safely
      if (responseModel.code == 200) {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        if (otp.trim().isEmpty) {
          // if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
          //   showDialog(
          //     context: context,
          //     builder: (BuildContext context) {
          //       return AlertDialog(
          //         insetPadding: EdgeInsets.zero,
          //         alignment: Alignment.centerRight,
          //         content: SizedBox(width: 400, child: ActivityFranchiseOtp()),
          //       );
          //     },
          //   );
          // } else {
            context.pushNamed(AppRouteFranchise.franchiseOtp.name);
          // }
        } else {
          final authState = ref.watch(authStateProvider);
          authState.signIn("franchise");
          context.goNamed(AppRouteFranchise.franchiseDashboard.name);
        }
      }
      if (responseModel.code == 204) {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) {
              print(responseModel.code);
              return AlertDialog(
                  actions: [
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Close"),
                      ),
                    ),
                  ],
                  content: SizedBox(
                    height: 200,
                    width: 140,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline_sharp,
                          color: Colors.red,
                          size: 72,
                        ),
                        SizedBox(height: 30,),
                        Text(
                            responseModel.message.toString(),style: TextStyle(fontSize: 16),),
                      ],
                    ),
                  ));
            });
      }else{
        {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${responseModel.message}'),
            ),
          );
        }
      }
    } catch (e) {
      throw Exception('Failed to generate OTP: $e');
    }
  }

  @override
  Future<void> deliveryLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.deliverySignup,
        data: {'email': email, 'otp': otp},
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        if (otp.trim().isEmpty) {
          // if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
          //   showDialog(
          //     context: context,
          //     builder: (BuildContext context) {
          //       return AlertDialog(
          //         insetPadding: EdgeInsets.zero,
          //         alignment: Alignment.centerRight,
          //         content: SizedBox(width: 400, child: ActivityDeliveryOtp()),
          //       );
          //     },
          //   );
          // } else {
            context.pushNamed(AppRouteDelivery.deliveryOtp.name);
          // }
        } else {
          final authState = ref.watch(authStateProvider);
          authState.signIn("delivery");
          context.goNamed(AppRouteDelivery.deliveryDashboard.name);
        }
      }
      if (responseModel.code == 204) {
        showDialog(
            barrierDismissible: false,
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                  actions: [
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Close"),
                      ),
                    ),
                  ],
                  content: SizedBox(
                    height: 200,
                    width: 140,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline_sharp,
                          color: Colors.red,
                          size: 72,
                        ),
                        Text(
                            "Dear ${email.split('@').first[0].toUpperCase()}${email.split('@').first.substring(1)}, your account is not activated.Please contact with admin for account activation.")
                      ],
                    ),
                  ));
            });
      } else {
        // context.pushNamed(AppRouteDelivery.notActiveAccount.name);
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
  Future<void> customerLogin(
      String email, String otp, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.customerSignup,
        data: {'email': email, 'otp': otp},
      );
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        if (otp.trim().isEmpty) {
          // ref.read(authStateProvider).setUserType("customer");
          if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  insetPadding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                  content: SizedBox(width: 400, child: ActivityCustomerOtp()),
                );
              },
            );
          } else {
            context.pushNamed(AppRouteCustomer.customerOtp.name);
          }
        } else {
          final authState = ref.watch(authStateProvider);
          authState.signIn("customer");
          context.goNamed(AppRouteAdmin.homepage.name);
        }
      } else {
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
  Future<void> verifyOTP(String email, String otp, String type,
      BuildContext context, WidgetRef ref) async {
    try {
      print(type);
      print(type == "franchise");
      final response = await _dio.post(
          context,
          type == "franchise"
              ? ApiConfig.franchiseOTP
              : type == "delivery"
                  ? ApiConfig.deliveryOTP
                  : ApiConfig.customerOTP,
          data: {'email': email, 'otp': otp});
      print(response);
      final responseModel = ServerStatus.fromJson(response);

      print("THIS IS A OTP ----------> ${responseModel.toJson()}");

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ref.read(timerProvider.notifier).stopTimer();
        final emailProvider = ref.watch(authEmailProvider);

        String id = responseModel.data['id'];
        emailProvider.id = id;
        final authState = ref.watch(authStateProvider);
        authState.setUserId(id);
        TokenProvider().setToken(responseModel.token.toString());
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );

        if (type == "franchise") {
          if (responseModel.profileComplete == true) {
            final authState = ref.watch(authStateProvider);
            authState.signIn("franchise");
            context.goNamed(AppRouteFranchise.franchiseDashboard.name);
          } else {
            if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
              Navigator.of(context).pop();
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    insetPadding: EdgeInsets.zero,
                    alignment: Alignment.centerRight,
                    content:
                        SizedBox(width: 400, child: ActivityFranchiseSignup()),
                  );
                },
              );
            } else {
              context.pushNamed(AppRouteFranchise.franchiseSignup.name);
            }
          }
        }
        else if (type == "delivery") {
          if (responseModel.profileComplete == true)
          {
            final authState = ref.watch(authStateProvider);
            authState.signIn("delivery");
            context.goNamed(AppRouteDelivery.deliveryDashboard.name);
          } else {
            if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
              Navigator.of(context).pop();

              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    insetPadding: EdgeInsets.zero,
                    alignment: Alignment.centerRight,
                    content:
                        SizedBox(width: 400, child: ActivityDeliverySignup()),
                  );
                },
              );
            } else {
              context.pushNamed(AppRouteDelivery.deliverySignup.name);
            }
          }
        }
        else if (type == "customer") {
          if (responseModel.profileComplete == true) {
            final authState = ref.watch(authStateProvider);
            authState.signIn("customer");
            await TokenProvider().setToken(responseModel.token.toString());
            await TokenProvider().setUserId(responseModel.id.toString());
            Navigator.of(context).pop();
            Navigator.of(context).pop();
            context.pushNamed(AppRouteAdmin.homepage.name);
          } else {
            if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
              Navigator.of(context).pop();

              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    insetPadding: EdgeInsets.zero,
                    alignment: Alignment.centerRight,
                    content:
                        SizedBox(width: 400, child: ActivityCustomerSignup()),
                  );
                },
              );
            } else {
              context.goNamed(AppRouteCustomer.customerSignup.name);
            }
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(type=="franchise" || type == "delivery" ? '${responseModel.message}':'${responseModel.error}'),
          ),
        );
      }
    } catch (e) {
      throw Exception('Failed to verify OTP: $e');
    }
  }

  @override
  Future<void> franchiseCompleteProfile(String id, UserModel userModel, String type, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.franchiseCompleteProfile + id,
        data: userModel.toJson(),
      );
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        Fluttertoast.showToast(
            msg: "Form Submitted successfully",
            timeInSecForIosWeb: 3);
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                  actions: [
                    Center(
                      child: ElevatedButton(
                          onPressed: () {
                            context.goNamed(AppRouteAdmin.homepage.name);
                          },
                          child: const Text('Close')
                      ),
                    )
                  ],
                  content:  SizedBox(
                    height: 250,
                    width: 180,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline_sharp,
                              color: Colors.red,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Dear User,",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Your account is under review, Wait for approval.",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )

              );
            });
      }else if(responseModel.code == 445) {
        showDialog(context: context, builder: (BuildContext context) {
          print("------------>"+ responseModel.code.toString());
          return AlertDialog(
              actions: [
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      context.goNamed(AppRouteAdmin.homepage.name);
                      // Navigator.pop(context);
                      // Navigator.pop(context);
                    },
                    child: const Text("Close"),
                  ),
                ),
              ],
              content: SizedBox(
                height: 200,
                width: 140,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline_sharp,
                      color: Colors.red,
                      size: 72,
                    ),
                    SizedBox(height: 30,),
                    Text(
                      responseModel.message.toString(),style: TextStyle(fontSize: 16),)
                  ],
                ),
              )
          );
        });
      }
    } catch (e) {
      throw Exception('Failed to complete profile: $e');
    }
  }

  @override
  Future<void> deliveryCompleteProfile(String id, UserModel userModel, String type, BuildContext context, WidgetRef ref) async {
    try {
      final response = await _dio.post(
        context,
        ApiConfig.deliveryCompleteProfile + id,
        data: userModel.toJson(),
      );
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                  actions: [
                    Center(
                      child: ElevatedButton(
                          onPressed: () {
                            context.goNamed(AppRouteAdmin.homepage.name);
                          },
                          child: const Text('Close')
                      ),
                    )
                  ],
                  content:  SizedBox(
                    height: 250,
                    width: 180,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline_sharp,
                              color: Colors.red,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Dear User,",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Your account is not activated. Please contact the admin for activation.",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[800],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
              );
            });
      }
    } catch (e) {
      throw Exception('Failed to complete profile: $e');
    }
  }

  @override
  Future<void> customerCompleteProfile(String id, UserModel userModel, String type, BuildContext context, WidgetRef ref) async {
    // try {
      final response = await _dio.post(
        context,
        ApiConfig.customerCompleteProfile + id,
        data: userModel.toJson(),
      );
      final responseModel = ServerStatus.fromJson(response);

      // Use a callback to access the context safely
      if (responseModel.code == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${responseModel.message}'),
          ),
        );
        final authState = ref.read(authStateProvider);
        authState.signIn("customer");
        // Navigator.of(context).pop();
        // Navigator.of(context).pop();
        context.pushNamed(AppRouteAdmin.homepage.name);
           print("success");
      }
    // } catch (e) {
    //   throw Exception('Failed to complete profile: $e');
    // }
  }

  @override
  Future<void> uploadFranchiseAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      PlatformFile item = file;
      final fileReadStream = item.readStream;
      if (fileReadStream == null) {
        throw Exception('Cannot read file from null stream');
      }
      final stream = http.ByteStream(fileReadStream);

      MultipartFile multipartFile = MultipartFile(
        stream,
        file.size,
        filename: file.name,
        contentType: DioMediaType.parse('image/${file.extension}'),
      );
      FormData formData = FormData.fromMap({
        'adhar_card': multipartFile,
      });
      final response = await _dio.post(
        context,
        "${ApiConfig.postFranchiseAadharCard}$id",
        data: formData,
      );

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        log("(˶˃ ᵕ ˂˶) AADHAR CARD UPLOADED SUCCESSFULLY (˶˃ ᵕ ˂˶)");
      } else {
        throw Exception(
            "Failed to upload Aadhaar card: ${responseModel.message}");
      }
    } catch (e) {
      log("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶) Error: $e");
      throw Exception("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶)");
    }
  }

  @override
  Future<void> uploadCustomerAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      PlatformFile item = file;
      final fileReadStream = item.readStream;
      if (fileReadStream == null) {
        throw Exception('Cannot read file from null stream');
      }
      final stream = http.ByteStream(fileReadStream);

      MultipartFile multipartFile = MultipartFile(
        stream,
        file.size,
        filename: file.name,
        contentType: DioMediaType.parse('image/${file.extension}'),
      );
      FormData formData = FormData.fromMap({
        'adhar_card': multipartFile,
      });
      final response = await _dio.post(
        context,
        "${ApiConfig.postCustomerAadharCard}$id",
        data: formData,
      );

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        log("(˶˃ ᵕ ˂˶) AADHAR CARD UPLOADED SUCCESSFULLY (˶˃ ᵕ ˂˶)");
      } else {
        throw Exception(
            "Failed to upload Aadhaar card: ${responseModel.message}");
      }
    } catch (e) {
      log("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶) Error: $e");
      throw Exception("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶)");
    }
  }

  @override
  Future<void> uploadDeliveryAadharCard(
    String id,
    PlatformFile file,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      PlatformFile item = file;
      final fileReadStream = item.readStream;
      if (fileReadStream == null) {
        throw Exception('Cannot read file from null stream');
      }
      final stream = http.ByteStream(fileReadStream);

      MultipartFile multipartFile = MultipartFile(
        stream,
        file.size,
        filename: file.name,
        contentType: DioMediaType.parse('image/${file.extension}'),
      );
      FormData formData = FormData.fromMap({
        'adhar_card': multipartFile,
      });
      final response = await _dio.post(
        context,
        "${ApiConfig.postDeliveryAadharCard}$id",
        data: formData,
      );

      final responseModel = ServerStatus.fromJson(response);
      if (responseModel.code == 200) {
        Fluttertoast.showToast(msg: responseModel.message.toString());
        log("(˶˃ ᵕ ˂˶) AADHAR CARD UPLOADED SUCCESSFULLY (˶˃ ᵕ ˂˶)");
      } else {
        throw Exception(
            "Failed to upload Aadhaar card: ${responseModel.message}");
      }
    } catch (e) {
      log("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶) Error: $e");
      throw Exception("(˶˃ ᵕ ˂˶) FAILED TO UPLOAD AADHAR CARD (˶˃ ᵕ ˂˶)");
    }
  }
}
