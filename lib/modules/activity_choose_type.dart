import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_login.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_signup.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_login.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_login.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_signup.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../provider/auth_provider.dart';
import '../utils/constants/colors.dart';
import '../utils/constants/custom_assets.dart';
import '../utils/constants/font_size.dart';
import '../widgets/border_container_white.dart';
import 'auth/admin/activity_admin_login.dart';

class ActivityChooseType extends HookConsumerWidget {
  const ActivityChooseType({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    return SizedBox(
      width: double.infinity,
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
            child: Text(
              'Select User Type',
              style: TextStyle(
                fontSize: FontSize.header,
                color: Colors.black,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.none,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const ResponsiveRowColumnItem(
            rowFlex: 1,
            child: SizedBox(
              height: 20,
            ),
          ),
          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: Center(
              child: ResponsiveRowColumn(
                rowMainAxisAlignment: MainAxisAlignment.spaceAround,
                columnCrossAxisAlignment: CrossAxisAlignment.center,
                columnMainAxisAlignment: MainAxisAlignment.center,
                rowMainAxisSize: MainAxisSize.max,
                columnMainAxisSize: MainAxisSize.max,
                layout: ResponsiveBreakpoints.of(context).equals(DESKTOP)?ResponsiveRowColumnType.ROW:ResponsiveRowColumnType.COLUMN,
                children: [
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: GestureDetector(
                        onTap: () {
                          // authState.setUserType('admin');
                          if(ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return  AlertDialog(
                                  insetPadding: EdgeInsets.zero,
                                  alignment: Alignment.centerRight,
                                  content: SizedBox(
                                      width: 400,
                                      child: ActivityAdminLogin()),
                                );
                              },);
                          } else {
                            context.goNamed(AppRouteAdmin.adminLogin.name);
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ContainerBorder(
                              width: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              height: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              child:
                              Image.asset(CustomAsset.adminGif,width: 80,height: 80,),
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'Admin',
                                style: TextStyle(
                                  color: KConstantColors.blackColor,
                                  fontSize: ResponsiveBreakpoints.of(context).equals(DESKTOP)?18:16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: GestureDetector(
                        onTap: () {
                          //
                            if(ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return  AlertDialog(
                                    insetPadding: EdgeInsets.zero,
                                    alignment: Alignment.centerRight,
                                    content: SizedBox(
                                        width: 400,
                                        child: ActivityFranchiseLogin()),
                                  );
                                },);
                            } else {
                              context.goNamed(AppRouteFranchise.franchiseLogin.name);
                            }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ContainerBorder(
                              width: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              height: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              child:
                              Image.asset(CustomAsset.sellerGif,width: 80,height: 80,),
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'Franchise Owner',
                                style: TextStyle(
                                  color: KConstantColors.blackColor,
                                  fontSize:  ResponsiveBreakpoints.of(context).equals(DESKTOP)?18:16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: GestureDetector(
                        onTap: () {
                          // authState.setUserType('delivery');
                          if(ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return  AlertDialog(
                                  insetPadding: EdgeInsets.zero,
                                  alignment: Alignment.centerRight,
                                  content: SizedBox(
                                      width: 400,
                                      child: ActivityDeliveryLogin()),
                                );
                              },);
                          } else {
                            context.goNamed(AppRouteDelivery.deliveryLogin.name);
                          }
                          },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ContainerBorder(
                                width: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                                height: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                                child:
                                Image.asset(CustomAsset.deliveryGif,width: 80,height: 80,),
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'Delivery Boy',
                                style: TextStyle(
                                  color: KConstantColors.blackColor,
                                  fontSize:  ResponsiveBreakpoints.of(context).equals(DESKTOP)?18:16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: GestureDetector(
                        onTap: () {
                          // authState.setUserType('customer');
                          if(ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return  AlertDialog(
                                  insetPadding: EdgeInsets.zero,
                                  alignment: Alignment.centerRight,
                                  content: SizedBox(
                                      width: 400,
                                      child: ActivityCustomerLogin()),
                                );
                              },);
                          } else {
                            context.goNamed(AppRouteCustomer.customerLogin.name);
                          }  },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ContainerBorder(
                              width: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              height: ResponsiveBreakpoints.of(context).equals(DESKTOP)?100:80,
                              child:
                              Image.asset(CustomAsset.customerGif,width: 90,height: 90,),
                            ),
                            SizedBox(height: 10,),
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                'Customer',
                                style: TextStyle(
                                  color: KConstantColors.blackColor,
                                  fontSize:  ResponsiveBreakpoints.of(context).equals(DESKTOP)?18:16,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
