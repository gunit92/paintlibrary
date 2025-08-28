import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_signup.dart';
import 'package:paint_lib/provider/admin/login_provider.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../../provider/admin_provider.dart';
import '../../../provider/user_provider.dart';
import '../../../utils/constants/custom_assets.dart';
import '../../../utils/constants/font_size.dart';
import '../../../utils/constants/text_styles.dart';
import '../../../utils/string_validators.dart';

class ActivityDeliveryLogin extends HookConsumerWidget {
  ActivityDeliveryLogin({super.key});

  TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailProvider = ref.watch(authEmailProvider);
    final loginState = ref.watch(loginStateProvider);

    return Scaffold(
      backgroundColor: KConstantColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: double.infinity,
          child: Form(
            key: _formKey,
            child: ResponsiveRowColumn(
                rowMainAxisAlignment: MainAxisAlignment.center,
                columnCrossAxisAlignment: CrossAxisAlignment.center,
                columnMainAxisAlignment: MainAxisAlignment.center,
                rowMainAxisSize: MainAxisSize.max,
                columnMainAxisSize: MainAxisSize.max,
                layout: ResponsiveRowColumnType.COLUMN,
                children: [
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Image.asset(
                      CustomAsset.splashLogo,
                    ),
                  ),
                  ResponsiveRowColumnItem(
                      rowFlex: 1, child: SizedBox(height: 30)),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Text(
                      "Delivery Boy Signup/ LogIn",
                      style: KCustomTextStyle.kBold(
                          context,
                          FontSize.kNormal,
                          KConstantColors.bgColorFaint,
                          false,
                          FontWeight.w600,
                          0.9),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  ResponsiveRowColumnItem(
                      rowFlex: 1, child: SizedBox(height: 50)),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: SizedBox(
                      width: 350,
                      child: Text(
                        "Enter your email id",
                        style: KCustomTextStyle.kBold(context, FontSize.kXLarge,
                            KConstantColors.grey, false, FontWeight.w600, 0.9),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                      rowFlex: 1, child: SizedBox(height: 20)),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: SizedBox(
                      width: 350,
                      child: TextFormField(
                        controller: emailController,
                        style:
                            KCustomTextStyle.kMedium(context, FontSize.kXLarge),
                        decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.email),
                            hintText: "user@gmail.com"),
                        validator: (value) {
                          final emailValidator =
                              ref.read(emailValidatorProvider);
                          if (value == null || value.isEmpty) {
                            return emailValidator;
                          }
                          // Validate mobile number using the provided validator
                          if (!EmailSubmitRegexValidator().isValid(value)) {
                            return 'Please enter a valid email id.';
                          }

                          return null;
                        },
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                      rowFlex: 1, child: SizedBox(height: 35)),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: SizedBox(
                      height: 35,
                      child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              final normalizedEmail = emailController.text.trim().toLowerCase();

                              emailProvider.mobile = normalizedEmail;
                              ref
                                  .read(loginStateProvider.notifier)
                                  .deliveryLogin(
                                  normalizedEmail, "", context, ref);
                              emailController.clear();
                              // context
                              //     .pushNamed(AppRouteDelivery.deliveryOtp.name);
                              //  ref.read(loginStateProvider.notifier).adminLogin(emailController.text, context);
                            }
                          },
                          child: const Text("Submit")),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                      rowFlex: 1, child: SizedBox(height: 70)),
                  // ResponsiveRowColumnItem(
                  //     child: Row(
                  //       children: [
                  //         SizedBox(
                  //           width: 60,
                  //         ),
                  //         Text(
                  //           "Don't have an account?     ",
                  //           style: TextStyle(fontSize: 15),
                  //         ),
                  //         InkWell(
                  //           onTap: () {
                  //             if (ResponsiveBreakpoints.of(context)
                  //                 .equals(DESKTOP)) {
                  //               showDialog(
                  //                 context: context,
                  //                 builder: (BuildContext context) {
                  //                   return AlertDialog(
                  //                     insetPadding: EdgeInsets.zero,
                  //                     alignment: Alignment.centerRight,
                  //                     content: SizedBox(
                  //                         width: 400,
                  //                         child: ActivityDeliverySignup()),
                  //                   );
                  //                 },
                  //               );
                  //             } else {
                  //               context.pushNamed(
                  //                   AppRouteDelivery.deliverySignup.name);
                  //             }
                  //           },
                  //           child: Text(
                  //             "Sign up",
                  //             style: TextStyle(
                  //               fontSize: 15, // Font size
                  //               fontWeight: FontWeight.bold, // Font weight
                  //               color: Colors.blue, // Link color
                  //               decoration: TextDecoration
                  //                   .underline, // Underline to mimic link
                  //             ),
                  //           ),
                  //         ),
                  //       ],
                  //     ))
                ]),
          ),
        ),
      ),
    );
  }
}
