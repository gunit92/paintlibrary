import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/dashboard_provider.dart';
import 'package:paint_lib/provider/token_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminDashboard extends HookConsumerWidget {
  ActivityAdminDashboard({super.key});
  FirebaseMessaging? messaging;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    messaging = FirebaseMessaging.instance;
    messaging!.getToken().then((value) {
      //call the API here
      print("token");
      print(value);
      // ref.read(authStateProvider).storeToken(value??'');
      // _updateFirebaseToken(value!);
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage event) {
      print("message received");
      print(event.notification);
      // print(event.notification!.body);
    });
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      print('Message clicked!');
      // Navigator.push(
      //   context,
      //   PageTransition(child: ActivityMySession()),
      // );
    });

    final dashboardAsyncValue = ref.watch(dashboardStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(dashboardStateProvider.notifier).fetchAdminDashboard(context,ref);

        // if(ref.read(authStateProvider).userId=='6703c137d113bd229e3ae3f6')
        // ref.read(authStateProvider).signOut();
      });
      return null;
    }, []);

     return ResponsiveBreakpoints.of(context).isDesktop ? Scaffold(
            appBar: PreferredSize(
                child: CustomAppBar(0),
                preferredSize: const Size.fromHeight(60)),
            drawerEnableOpenDragGesture: true,
            drawer: adminNavDrawer(index: 0),
            backgroundColor: KConstantColors.backgroundColor,
            body: SizedBox(
              width: double.infinity,
              child: ResponsiveRowColumn(
                rowMainAxisAlignment: MainAxisAlignment.start,
                columnCrossAxisAlignment: CrossAxisAlignment.center,
                columnMainAxisAlignment: MainAxisAlignment.center,
                layout: ResponsiveRowColumnType.ROW,
                children: [
                  if (ResponsiveBreakpoints.of(context).isDesktop)
                    ResponsiveRowColumnItem(
                      child: adminNavDrawer(index: 0),
                    ),
                  ResponsiveRowColumnItem(child: Spacer()),
                  ResponsiveRowColumnItem(
                    child: ResponsiveRowColumn(
                      rowMainAxisAlignment: MainAxisAlignment.start,
                      columnCrossAxisAlignment: CrossAxisAlignment.start,
                      columnMainAxisAlignment: MainAxisAlignment.start,
                      rowMainAxisSize: MainAxisSize.max,
                      columnMainAxisSize: MainAxisSize.max,
                      layout: ResponsiveRowColumnType.COLUMN,
                      children: [
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20.0),
                            child: Text(
                              "Welcome To Admin Dashboard",
                              style: KCustomTextStyle.kBold(
                                  context,FontSize.kNormal,KConstantColors.bgColorFaint , false,FontWeight.w700,0.9),
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ),
                        ResponsiveRowColumnItem(
                            child: SizedBox(
                              height: 50,
                            )
                        ),
                        ResponsiveRowColumnItem(
                          rowFlex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0),
                            child: Container(
                              height: 55,
                              width: 1190,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8.0),
                              color: KConstantColors.lightGrey,
                              child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        'Order ID',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(width: 10,),
                                    SizedBox(
                                      width: 90,
                                      child: Text(
                                        'Product ID',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Customer\nName',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Pickup\nLocation',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Delivery\nLocation',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Owner\nID',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Owner\nName',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Owner\nLocation',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Product Pic',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        'Painting damage details',
                                        style: TextStyle(
                                            color: KConstantColors
                                                .blackColor,
                                            fontWeight:
                                            FontWeight.bold),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ]),
                            ),
                          ),
                        ),
                        if(dashboardAsyncValue.dashboards!=null)
                        ResponsiveRowColumnItem(
                          child: Container(
                              width: 1220,
                              height: 500,
                              child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0),
                                  child: ListView.builder(
                                    itemCount: dashboardAsyncValue.dashboards!.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      return Card(
                                        child: Container(
                                          color: KConstantColors.whiteColor,
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                  width: 50,
                                                  child: Text(
                                                      dashboardAsyncValue.dashboards?[index].orderId ?? "N/A",
                                                      textAlign: TextAlign.center
                                                  )
                                              ),
                                              SizedBox(width: 1,),
                                              SizedBox(
                                                width: 80,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].productId ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(width: 1,),
                                              SizedBox(
                                                width: 50,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].customerName ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(width: 6,),
                                              SizedBox(
                                                width: 100,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].pickupLocation ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(
                                                width: 80,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].deliveryLocation ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(width: 40,),
                                              SizedBox(
                                                width: 40,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].franchiseOwnerId ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(width: 30,),
                                              SizedBox(
                                                width: 80,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].franchiseOwnerName ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                              SizedBox(width: 20,),
                                              SizedBox(
                                                width: 80,
                                                child: Text(
                                                  (dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.area != null &&
                                                      dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.pinCode != null)
                                                      ? '${dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.area} - (${dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.pinCode})'
                                                      : "N/A",
                                                  textAlign: TextAlign.center,
                                                ),

                                              ),
                                              SizedBox(
                                                width: 150,
                                                child: Image.network(
                                                  ApiConfig.imageUrl+dashboardAsyncValue.dashboards![index].productImage.toString(),
                                                  width: 100,
                                                  height: 100,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 80,
                                                child: Text(
                                                    dashboardAsyncValue.dashboards?[index].paintingDamageStatus ?? "N/A",
                                                    textAlign: TextAlign.center
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  )
                              )
                          ),
                        )
                      ],
                    ),
                  ),
                  ResponsiveRowColumnItem(child: Spacer()),
                ],
              ),
            ),
     )
         :
     Scaffold(
       appBar: PreferredSize(
           preferredSize: const Size.fromHeight(60),
           child: CustomAppBar(0)),
       drawerEnableOpenDragGesture: true,
       endDrawer: adminNavDrawer(index: 0),
       backgroundColor: KConstantColors.backgroundColor,
       body: Column(
           children: [
             const Padding(
               padding: EdgeInsets.only(top: 25.0, left: 15),
               child: Align(
                 alignment: Alignment.topLeft,
                 child: Text(
                   "Welcome To Admin Dashboard",
                   style:
                   TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                 ),
               ),
             ),
             SizedBox(
               height: 500,
               child: Padding(
                 padding: const EdgeInsets.all(16.0),
                 child: ListView.builder(
                   itemCount: dashboardAsyncValue.dashboards?.length ?? 0,
                   itemBuilder: (BuildContext context, int index) {
                     return Padding(
                       padding: const EdgeInsets.symmetric(vertical: 8.0),
                       child: Card(
                         elevation: 2,
                         shape: RoundedRectangleBorder(
                           borderRadius: BorderRadius.circular(10),
                         ),
                         child: Padding(
                           padding: const EdgeInsets.all(12.0),
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               RichText(
                                 text: TextSpan(
                                   children: [
                                     TextSpan(
                                       text:
                                       "Order ID: ${dashboardAsyncValue.dashboards?[index].orderId ?? "N/A"}",
                                       style: const TextStyle(
                                           fontSize: 18,
                                           color: Colors.black,
                                           fontWeight: FontWeight.bold),
                                     ),
                                   ],
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Product ID: ${dashboardAsyncValue.dashboards?[index].productId ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Customer Name: ${dashboardAsyncValue.dashboards?[index].customerName ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Pickup Location: ${dashboardAsyncValue.dashboards?[index].pickupLocation ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Delivery Location: ${dashboardAsyncValue.dashboards?[index].deliveryLocation ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Owner ID: ${dashboardAsyncValue.dashboards?[index].franchiseOwnerId ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Owner Name: ${dashboardAsyncValue.dashboards?[index].franchiseOwnerName ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 5),
                               Row(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text(
                                     "Owner Location: ",
                                     style: const TextStyle(
                                       fontSize: 16,
                                       color: Colors.black,
                                     ),
                                   ),
                                   Expanded(
                                     child: Text(
                                       (dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.area != null &&
                                           dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.pinCode != null)
                                           ? '${dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.area} - (${dashboardAsyncValue.dashboards?[index].franchiseOwnerLocation?.pinCode})'
                                           : "N/A",
                                       softWrap: true,
                                     ),
                                   ),
                                 ],
                               ),
                               const SizedBox(height: 5),
                               Text(
                                 "Painting Damage Details: ${dashboardAsyncValue.dashboards?[index].paintingDamageStatus ?? "N/A"}",
                                 style: const TextStyle(
                                   fontSize: 16,
                                   color: Colors.black,
                                 ),
                               ),
                               const SizedBox(height: 10),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                 children: [
                                   InkWell(
                                     onTap: () {
                                       showDialog(
                                           context: context,
                                           builder: (BuildContext context) {
                                             return AlertDialog(
                                               content: Container(
                                                 child: Image.network(
                                                   ApiConfig.imageUrl +
                                                       dashboardAsyncValue.dashboards![index].productImage.toString(),
                                                   width: 100,
                                                   height: 100,
                                                 ),
                                               ),
                                             );
                                           });
                                     },
                                     child: Image.network(
                                       ApiConfig.imageUrl +
                                           dashboardAsyncValue.dashboards![index].productImage.toString(),
                                       width: 50,
                                       height: 50,
                                     ),
                                   ),
                                 ],
                               )
                             ],
                           ),
                         ),
                       ),
                     );
                   },
                 ),
               ),
             ),
           ]
       ),
     );
  }
}
