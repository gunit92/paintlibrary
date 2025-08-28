import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/feedback_provider.dart';
import 'package:paint_lib/provider/profile_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/border_container_drawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class deliveryNavDrawer extends HookConsumerWidget {
  int index=0;
  deliveryNavDrawer({super.key,required this.index});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final auth=ref.read(authStateProvider);
    final franchiseAsyncValue = ref.watch(profileStateProvider);
    useEffect((){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(profileStateProvider.notifier).fetchDeliveryProfile(context,ref);
      });
      return null;
    },[]);
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 50, end: 200),
      duration:  Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Container(
          width: 250,
          decoration: BoxDecoration(
              color: KConstantColors.whiteColor,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Drawer(
            backgroundColor: Colors.white,
            elevation: 10,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              children: [
                SizedBox(height: 6,),
                if(!ResponsiveBreakpoints.of(context).isDesktop)
                  Padding(
                    padding: const EdgeInsets.only(left: 5.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(CustomAsset.customer),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Text(
                              "${franchiseAsyncValue.franchises!.firstName ?? "N/A"} ${franchiseAsyncValue.franchises!.lastName ?? "N/A"}",
                              style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                                "${franchiseAsyncValue.franchises?.location?.area ?? "N/A"}"
                              ),

                            SizedBox(width: 6,),
                            Text(
                                "(${franchiseAsyncValue.franchises?.location?.pinCode ?? "N/A"})"
                            ),
                          ],
                        ),
                        Divider(height: 20,),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.email,size: 20,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                              franchiseAsyncValue.franchises!.email??"N/A",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Icon(Icons.phone,size: 20,color: KConstantColors.primaryColor),
                            SizedBox(width: 10,),
                            Text(
                              franchiseAsyncValue.franchises!.mobNo??"N/A",
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 15),
                        Row(
                          children: [
                            Image.asset(CustomAsset.placeHolder,width: 20,height: 20,),
                            SizedBox(width: 10,),
                            Expanded(
                              child: Text(
                                "${franchiseAsyncValue.franchises!.address ?? "N/A"}",
                                style: TextStyle(fontSize: 16),
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 3,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            SizedBox(height: 10,),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    TextEditingController _feedbackDescriptionController = TextEditingController();
                                    return AlertDialog(
                                      title: Padding(
                                        padding: const EdgeInsets.only(top: 10.0),
                                        child: Center(child: Text("Feedback",style: TextStyle(fontSize: 20),)),
                                      ),
                                      content: Container(
                                        width: 300,
                                        height: 150,
                                        child: SingleChildScrollView(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              TextField(
                                                controller: _feedbackDescriptionController,
                                                maxLength: 1000,
                                                maxLines: 4,
                                                decoration: InputDecoration(
                                                  hintText: "Enter feedback description",
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            if (_feedbackDescriptionController.text.trim().isEmpty) {
                                              // Show an alert box if the TextField is empty
                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return AlertDialog(
                                                    title: Text("Error"),
                                                    content: Text("Please enter feedback."),
                                                    actions: [
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.of(context).pop();
                                                        },
                                                        child: Text("OK"),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            } else {
                                              ref.read(feedbackStateProvider.notifier).addDeliveryFeedback(
                                                context,
                                                ref,
                                                _feedbackDescriptionController.text,
                                              );
                                              Navigator.of(context).pop();
                                            }
                                          },
                                          child: Text("Submit"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Text("Share Your Feedback"),
                            ),
                          ],
                        ),
                        SizedBox(height: 6,),
                        Divider(height: 20,),
                      ],
                    ),
                  ),
                ListTile(
                  title:  Text('Dashboard',style: KCustomTextStyle.kSemiBold(context,16,),),
                  leading:  ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index==0,
                      child: Image.asset(CustomAsset.dashboard,width: 35,height: 35,)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  ),
                  selected: index==0,// Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteDelivery.deliveryDashboard.name);
                  },
                ),
                ListTile(
                  title:  Text('All Orders',style: KCustomTextStyle.kSemiBold(context,16),),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index==1,
                      child: Image.asset(CustomAsset.customerDrawer,width: 35,height: 35,)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  ), selected: index==1,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),// Customers
                  onTap: () {
                    // Navigator.pop(context);
                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteDelivery.deliveryAllOrders.name);
                    } else {
                      context.goNamed(AppRouteDelivery.deliveryAllOrders.name);
                    }
                  },
                ),
                ListTile(
                  title:  Text('Delivered Order',style: KCustomTextStyle.kSemiBold(context,16),),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index==2,
                      child: const Icon(Icons.delivery_dining)
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  ),selected: index==2,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),// Delivery boys
                  onTap: () {

                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteDelivery.deliveryDeliveredOrders.name);
                    }else {
                      context.goNamed(
                          AppRouteDelivery.deliveryDeliveredOrders.name);
                    }},
                ),
                ListTile(
                  title:  Text('Returned Order',style: KCustomTextStyle.kSemiBold(context,16),),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index==3,
                      child: const Icon(Icons.shopping_cart)
                  ), // Products icon
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  ),selected: index==3,
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    if (ResponsiveBreakpoints.of(context).isMobile) {
                      context.pushNamed(AppRouteDelivery.deliveryReturnedOrders.name);
                    }else {
                      context.goNamed(
                          AppRouteDelivery.deliveryReturnedOrders.name);
                    }},
                ),
                ListTile(
                  title:  Text('Logout',style: KCustomTextStyle.kSemiBold(context,16),),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index==10,child: const Icon(Icons.logout)), // Support icon
                  onTap: () {
                    auth.signOut();
                    context.goNamed(AppRouteAdmin.splash.name);
                  },
                ),
              ],
            ),
          )
        );
      },
    );
  }
}