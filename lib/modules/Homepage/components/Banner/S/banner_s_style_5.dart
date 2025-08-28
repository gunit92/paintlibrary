import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:paint_lib/modules/auth/admin/activity_admin_login.dart';
import 'package:paint_lib/modules/auth/delivery/activity_delivery_login.dart';
import 'package:paint_lib/modules/auth/franchise/activity_franchise_login.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'banner_s.dart';

class BannerSStyle5 extends StatelessWidget {
  const BannerSStyle5({
    super.key,
    this.image = "https://imgs.search.brave.com/NSO8ydHcZtHolcUxENTRpActc8m_ZQSN8DVHDLCqNu4/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9pbWcu/ZnJlZXBpay5jb20v/ZnJlZS1waG90by9h/cnJhbmdlbWVudC1i/bGFjay1mcmlkYXkt/c2hvcHBpbmctY2Fy/dHMtd2l0aC1jb3B5/LXNwYWNlXzIzLTIx/NDg2NjcwNDcuanBn/P3NlbXQ9YWlzX2h5/YnJpZA",
    required this.title,
    required this.press,
    this.subtitle,
    this.bottomText,
  });
  final String? image;
  final String title;
  final String? subtitle, bottomText;

  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return BannerS(
      image: image!,
      press: press,
      children: [
        ResponsiveBreakpoints.of(context).isDesktop ? SizedBox() : Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16 / 2, vertical: 16 / 8),
                      color: Colors.white,
                      child: Text(
                        "Make money with us",
                        style: const TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    InkWell(
                      onTap: (){
                        if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                          // showDialog(
                          //   context: context,
                          //   builder: (BuildContext context) {
                          //     return AlertDialog(
                          //       insetPadding: EdgeInsets.zero,
                          //       alignment: Alignment.centerRight,
                          //       content: SizedBox(width: 400, child: ActivityFranchiseLogin()),
                          //     );
                          //   },
                          // );
                          context.goNamed(AppRouteFranchise.franchiseLogin.name);
                        } else {
                          context.goNamed(AppRouteFranchise.franchiseLogin.name);
                        }
                      },
                      child: Text(
                        'Become a Franchise',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: (){
                        if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                          // showDialog(
                          //   context: context,
                          //   builder: (BuildContext context) {
                          //     return AlertDialog(
                          //       insetPadding: EdgeInsets.zero,
                          //       alignment: Alignment.centerRight,
                          //       content: SizedBox(width: 400, child: ActivityDeliveryLogin()),
                          //     );
                          //   },
                          // );
                          context.pushNamed(AppRouteDelivery.deliveryLogin.name);
                        } else {
                          context.pushNamed(AppRouteDelivery.deliveryLogin.name);
                        }
                      },
                      child: Text(
                        'Become a Delivery Partner',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    // const SizedBox(height: 20),
                  ],
                ),
              ),
              // Expanded(
              //   child: Column(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       if (subtitle != null)
              //         Container(
              //           padding: const EdgeInsets.symmetric(
              //               horizontal: 16 / 2,
              //               vertical: 16 / 8),
              //           color: Colors.white70,
              //           child: Text(
              //             subtitle!,
              //             style: const TextStyle(
              //               color: Colors.black54,
              //               fontWeight: FontWeight.bold,
              //               fontSize: 12,
              //             ),
              //           ),
              //         ),
              //       const SizedBox(height: 16 / 2),
              //       Text(
              //         title.toUpperCase(),
              //         style: const TextStyle(
              //           fontSize: 28,
              //           fontWeight: FontWeight.w900,
              //           color: Colors.white,
              //           height: 1,
              //         ),
              //       ),
              //       // const SizedBox(height: 16 / 4),
              //       if (bottomText != null)
              //         Text(
              //           bottomText!,
              //           style: const TextStyle(
              //             color: Colors.white,
              //             fontSize: 12,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         )
              //     ],
              //   ),
              // ),
              // const SizedBox(width: 16),
             // Icon(Icons.arrow_right_alt_rounded),
            ],
          ),
        ),
      ],
    );
  }
}
