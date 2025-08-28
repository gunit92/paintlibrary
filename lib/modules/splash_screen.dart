import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../provider/auth_provider.dart';
import '../utils/constants/colors.dart';
import '../utils/constants/custom_assets.dart';
import '../utils/constants/font_size.dart';
import '../utils/constants/text_styles.dart';

class SplashScreen extends HookConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    if(authState.userType=='admin'){
         WidgetsBinding.instance.addPostFrameCallback((_) {
             context.goNamed(AppRouteAdmin.adminDashboard.name);
         });
    }
    else  if(authState.userType=='franchise'){
         WidgetsBinding.instance.addPostFrameCallback((_) {

           context.goNamed(AppRouteFranchise.franchiseDashboard.name);
         });
    }
    else if(authState.userType=='customer'){
         WidgetsBinding.instance.addPostFrameCallback((_) {

             context.goNamed(AppRouteCustomer.myOrder.name);

         });
    }
   else  if(authState.userType=='delivery'){
         WidgetsBinding.instance.addPostFrameCallback((_) {
             context.goNamed(AppRouteDelivery.deliveryDashboard.name);
         });
    }

    return Scaffold(
      backgroundColor: KConstantColors.whiteColor,
      body: userUI(context),
    );
  }

  Widget userUI(BuildContext context){
    return SizedBox(
      width: double.infinity,
      child: ResponsiveRowColumn(
        rowMainAxisAlignment: MainAxisAlignment.center,
        columnCrossAxisAlignment: CrossAxisAlignment.center,
        columnMainAxisAlignment: MainAxisAlignment.center,
        rowMainAxisSize: MainAxisSize.max,
        columnMainAxisSize: MainAxisSize.max,
        layout:ResponsiveRowColumnType.COLUMN,
        children: [

          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: Image.asset(CustomAsset.splashLogo,),
          ),

          if(!ResponsiveBreakpoints.of(context).equals(DESKTOP))
          const ResponsiveRowColumnItem(
              rowFlex: 1,child: SizedBox(height: 40,)),

          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: SizedBox(
              height: 35,
              child: ElevatedButton(
                  onPressed: () {
                    // if(ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                    //   showDialog(
                    //   context: context,
                    //   builder: (BuildContext context) {
                    //   return  AlertDialog(
                    //     insetPadding: EdgeInsets.zero,
                    //     alignment: Alignment.centerRight,
                    //     content: SizedBox(
                    //         width: 400,
                    //         // child: ActivityAdminLogin()),
                    //         child: ActivityChooseType()),
                    //   );
                    // },);
                    // } else {
                    //   context.goNamed(AppRouteAdmin.choose.name);
                    // }
                    ///
                    // context.goNamed(AppRouteAdmin.choose.name);
                    context.goNamed(AppRouteCustomer.onboarding.name);

                  },
                  child:  Text("Get Started", style:KCustomTextStyle.kLight(context,FontSize.kXLarge,KConstantColors.whiteColor )),),
            ),
          ),
        ],
      ),
    );
  }
}
