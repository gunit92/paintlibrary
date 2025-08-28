import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/border_container_drawer.dart';

class adminNavDrawer extends HookConsumerWidget {
  int index = 0;
  adminNavDrawer({super.key, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.read(authStateProvider);
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 50, end: 200),
      duration: Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Container(
          width: 250,
          decoration: BoxDecoration(
              color: KConstantColors.whiteColor,
              borderRadius: BorderRadius.circular(20)),
          child: Drawer(
            backgroundColor: Colors.white,
            elevation: 10,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              children: [
                SizedBox(
                  height: 6,
                ),
                ListTile(
                  title: Text(
                    'Dashboard',
                    style: KCustomTextStyle.kSemiBold(
                      context,
                      16,
                    ),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 0,
                      child: Image.asset(
                        CustomAsset.dashboard,
                        width: 35,
                        height: 35,
                      )),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 0, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor:
                      KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminDashboard.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'Category',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 1,
                      child: Image.asset(
                        CustomAsset.category,
                        width: 35,
                        height: 35,
                      )),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 1, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor.withOpacity(0.6), // Category icon
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminCategory.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'Location',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 2,
                      child: Image.asset(
                        CustomAsset.location,
                        width: 35,
                        height: 35,
                      )),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 2, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor
                      .withOpacity(0.6), // Location icon
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminLocation.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'All Franchise Owners',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 3,
                      child: Image.asset(
                        CustomAsset.owner,
                        width: 35,
                        height: 35,
                      )),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 3, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor:
                      KConstantColors.primaryColor.withOpacity(0.6),
                  // Franchise owners
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminOwner.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'All Customers',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 4,
                      child: Image.asset(
                        CustomAsset.customerDrawer,
                        width: 35,
                        height: 35,
                      )),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 4, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor
                      .withOpacity(0.6), // Customers
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminCustomer.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'All Delivery boys',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 5,
                      child: const Icon(Icons.delivery_dining)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 5, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor: KConstantColors.primaryColor
                      .withOpacity(0.6), // Delivery boys
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminDelivery.name);
                  },
                ),
                ExpansionTile(
                  title: Text('Catalog Management',
                      style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 6,
                      child: const Icon(Icons.inventory)),
                  children: [
                    ListTile(
                      title: Text(
                        'Add products',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading: const Icon(Icons.add_box),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 6, // Dashboard icon is relevant here
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.addProducts.name);
                      },
                    ),
                    ListTile(
                      title: Text(
                        'All Products',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading: const Icon(Icons.shopping_cart), // Products icon
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 7, // Dashboard icon is relevant here
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.productList.name);
                      },
                    ),
                  ],
                ),
                ExpansionTile(
                  title: Text('Inventory',
                      style: KCustomTextStyle.kSemiBold(context, 16)),
                  leading: ContainerDrawer(
                    // width: 35,
                    // height: 35,
                    selected: index == 18,
                    child: Center(
                      child: Icon(Icons.filter_frames_rounded),
                    ),
                  ),
                  children: [
                    ListTile(
                      title: Text(
                        'All Orders',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading: const Icon(Icons.event),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 8,
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.allOrders.name);
                      },
                    ),
                    ListTile(
                      title: Text(
                        'Received painting',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading:
                          const Icon(Icons.receipt), // Received painting icon
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 9,
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.returnedOrders.name);
                      },
                    ),
                    // ListTile(
                    //   title: Text(
                    //     'Canceled orders',
                    //     style: KCustomTextStyle.kSemiBold(context, 16),
                    //   ),
                    //   leading: const Icon(Icons.cancel), // Canceled orders icon
                    //   shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(8)),
                    //   selected: index == 10, // Dashboard icon is relevant here
                    //   selectedColor: KConstantColors.whiteColor,
                    //   selectedTileColor:
                    //       KConstantColors.primaryColor.withOpacity(0.6),
                    //   onTap: () {
                    //     Navigator.pop(context);
                    //   },
                    // ),
                  ],
                ),
                ExpansionTile(
                  title: Text(
                    'Subscription',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 11,
                      child:
                          const Icon(Icons.subscriptions)), // Subscription icon
                  children: [
                    ListTile(
                      title: Text(
                        'Subscription plans',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading: ContainerDrawer(
                          width: 35,
                          height: 35,
                          selected: index == 12,
                          child: const Icon(Icons
                              .format_list_bulleted)), // Subscription plans icon
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 12, // Dashboard icon is relevant here
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.subscriptionList.name);
                      },
                    ),
                    ListTile(
                      title: Text(
                        'Subscribed users',
                        style: KCustomTextStyle.kSemiBold(context, 16),
                      ),
                      leading: ContainerDrawer(
                          width: 35,
                          height: 35,
                          selected: index == 13,
                          child: const Icon(
                              Icons.person)), // Subscribed users icon
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      selected: index == 13, // Dashboard icon is relevant here
                      selectedColor: KConstantColors.whiteColor,
                      selectedTileColor:
                          KConstantColors.primaryColor.withOpacity(0.6),
                      onTap: () {
                        context.goNamed(AppRouteAdmin.subscribedUsers.name);
                      },
                    ),
                  ],
                ),
                ListTile(
                  title: Text(
                    'Reports',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 14,
                      child: const Icon(Icons.bar_chart)), // Reports icon
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 14, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor:
                      KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteAdmin.trendingReports.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'User Feedbacks',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 15,
                      child: const Icon(Icons.feedback)), // Feedback icon
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 15, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor:
                      KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteAdmin.adminFeedbacks.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'Support Requests',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 16,
                      child: const Icon(Icons.support_agent)), // Support icon
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  selected: index == 16, // Dashboard icon is relevant here
                  selectedColor: KConstantColors.whiteColor,
                  selectedTileColor:
                      KConstantColors.primaryColor.withOpacity(0.6),
                  onTap: () {
                    context.goNamed(AppRouteAdmin.supportRequests.name);
                  },
                ),
                ListTile(
                  title: Text(
                    'Logout',
                    style: KCustomTextStyle.kSemiBold(context, 16),
                  ),
                  leading: ContainerDrawer(
                      width: 35,
                      height: 35,
                      selected: index == 17,
                      child: const Icon(Icons.logout)), // Support icon
                  onTap: () {
                    auth.signOut();
                    context.goNamed(AppRouteAdmin.splash.name);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
