import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/provider/location_provider.dart';
import 'package:paint_lib/provider/subscription_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminSubscribedUsers extends HookConsumerWidget {
  ActivityAdminSubscribedUsers({super.key});
  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subscriptionAsyncValue = ref.watch(subscriptionStateProvider);
    final locationP = ref.watch(locationStateProvider);
    final locationList = locationP.locationList;

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(subscriptionStateProvider.notifier).fetchSubscribedUsers(context);
        ref.read(locationStateProvider.notifier).getActiveLocation(context);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CustomAppBar(13)),
        drawerEnableOpenDragGesture: true,
        drawer: adminNavDrawer(index: 13),
        backgroundColor: KConstantColors.backgroundColor,
        body: subscriptionAsyncValue.subscriptions == null
            ? const Center(
          child: const CircularProgressIndicator(),
        )
            : _buildSubscriptionList(
            context,
            subscriptionAsyncValue.subscriptions ?? [],
            locationList,
            ref))

    // MOBILE------------>
        : Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CustomAppBar(13)),
        drawerEnableOpenDragGesture: true,
        endDrawer: adminNavDrawer(index: 13),
        backgroundColor: KConstantColors.backgroundColor,
        body: subscriptionAsyncValue.subscriptions == null
            ? const Center(
          child: const CircularProgressIndicator(),
        )
            : _buildSubscriptionApp(
            context,
            subscriptionAsyncValue.subscriptions ?? [],
            locationList,
            ref),
    );
  }
  Widget _buildSubscriptionApp(
      BuildContext context,
      List<SubscriptionModel> subscriptionModel,
      List<LocationModel>? locationList,
      WidgetRef ref,
      ){

    final searchQuery = useState("");
    // final selectedDate = useState<DateTime?>(null);
    // Filter orders based on search query
    final filteredSubscription = useMemoized(() {
      print("query Search");
      print(subscriptionModel.length);
      if (searchQuery.value.isEmpty) {
        // If there is no search query and no selected date, return all orders
        return subscriptionModel;
      } else {
        return (subscriptionModel).where((subscription) {
          final planName = subscription.planId?.planName?.toLowerCase()??'';
          final customerName = subscription.customerId!.firstName!.toLowerCase()+" "+subscription.customerId!.lastName!.toLowerCase();
          final query = searchQuery.value.toLowerCase();

          // Check if the order fields contain the search query
          final matchesSearch = planName.contains(query.toLowerCase()) ||
              customerName.contains(query.toLowerCase());
          // Return true if both search and date match
          return matchesSearch;
        }).toList();
      }
    }, [searchQuery.value]);

    print(filteredSubscription);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 25.0, left: 15),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                "All Subscribed User List",
                style:
                TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(height: 10,),
          ResponsiveRowColumnItem(child:
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? MediaQuery.of(context).size.width * 0.25 : MediaQuery.of(context).size.width * 0.85,
              height: 40,
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search Orders",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 12,
                  ),
                ),
                onChanged: (val) {
                  searchQuery.value = val;
                },
              ),
            ),
          ),),
          SizedBox(height: 10,),
          ResponsiveRowColumnItem(
            rowFlex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                height: 40,
                // width: ResponsiveBreakpoints.of(context).isDesktop
                //     ? MediaQuery.of(context).size.width * 0.756
                //     : MediaQuery.of(context).size.width * 0.97,
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.yellow.shade700),
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    const SizedBox(width: 5,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Subscription ID',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Customer Name',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Plan Name',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Plan Duration',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Rent Amount',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Starting Date',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Plan Expiration Date',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Deposit Amount',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 20,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Location',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 30,),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'Status',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(
                      width: 100,
                      child: Text(
                        'View',
                        style: TextStyle(
                            color: KConstantColors.blackColor,
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
            ResponsiveRowColumnItem(
              child: SizedBox(
                // width: MediaQuery.of(context).size.width < 600 ? MediaQuery.of(context).size.width * 2.4:
                // MediaQuery.of(context).size.width > 1200 ? MediaQuery.of(context).size.width * 1.1:
                // MediaQuery.of(context).size.width > 900 ? MediaQuery.of(context).size.width * 1.4:
                // MediaQuery.of(context).size.width > 700 ? MediaQuery.of(context).size.width * 1.7:
                // MediaQuery.of(context).size.width > 600 ? MediaQuery.of(context).size.width * 1.95:
                // MediaQuery.of(context).size.width * 1.1,
                height: MediaQuery.of(context).size.height * 0.67,
                width: MediaQuery.of(context).size.width * 3.2,
                child: ListView.builder(
                  itemCount: filteredSubscription.length,
                  itemBuilder: (BuildContext context, int index) {
                    // final subscription = subscriptionModel[index];
                    return Card(
                      color:filteredSubscription[index].isActive == false ? Colors.red[100] : null,
                      elevation: 5,
                      shadowColor: Colors.yellow.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            const SizedBox(
                              width: 60,
                            ),
                            SizedBox(
                              width: 30,
                              child: Text(
                                filteredSubscription[index].genratedSubscriptionId ?? "N/A",
                                // "1",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 60,),
                            SizedBox(
                              width: 100,
                              child: Text(
                                filteredSubscription[index].customerId!=null ? "${filteredSubscription[index].customerId!.firstName} ${filteredSubscription[index].customerId!.lastName}" : "N/A",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 20,),
                            SizedBox(
                              width: 80,
                              child: Text(
                                "${filteredSubscription[index].planId?.planName}",
                                // "6 months",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 65,),
                            SizedBox(
                              width: 50,
                              child: Text(
                                "${filteredSubscription[index].planId?.planDuration}",
                                // "1000000",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 60,),
                            SizedBox(
                              width: 50,
                              child: Text(
                                "${filteredSubscription[index].planId?.rentAmount}",
                                // subscriptionAsyncValue.email ?? "N/A",
                                // "10000",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 55,),
                            SizedBox(
                              width: 100,
                              child: Text(
                                "${filteredSubscription[index].startDate?.toString().substring(0, 10) ?? "N/A"}",
                                // subscriptionAsyncValue.email ?? "N/A",
                                // "1000",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 25,),
                            SizedBox(
                              width: 100,
                              child: Text(
                                "${filteredSubscription[index].endDate?.toString().substring(0, 10) ?? "N/A"}",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 30,),
                            SizedBox(
                              width: 50,
                              child: Text(
                                "${filteredSubscription[index].planId?.depositAmount}",
                                // subscriptionAsyncValue.email ?? "N/A",
                                // "10000",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 50,),
                            SizedBox(
                              width: 100,
                              child: Text(
                                filteredSubscription[index].customerId?.address != null
                                    ? filteredSubscription[index].customerId!.address.toString()
                                    : "N/A",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 45,),
                            SizedBox(
                              width: 50,
                              child: Text(
                                filteredSubscription[index].isActive == true
                                    ? "Active"
                                    : "Inactive",
                                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(width: 40,),
                            SizedBox(
                              width: 50,
                              child: IconButton(
                                onPressed: () {
                                  context.goNamed(AppRouteAdmin.viewDeposit.name,extra: filteredSubscription[index].customerId!.sId);
                                },
                                icon: Icon(Icons.remove_red_eye), // Eye icon
                                color: Colors.black, // Optional: Customize color
                                iconSize: 24, // Optional: Customize size
                              ),
                            ),
                            // SizedBox(
                            //   width: 100,
                            //   child: InkWell(
                            //     onTap: () async {
                            //       subscriptionAsyncValue.subscriptions![index].status =
                            //       subscriptionAsyncValue.subscriptions![index].status == true ? false : true;
                            //
                            //       await ref
                            //           .read(subscriptionStateProvider.notifier)
                            //           .toggleSubscription(
                            //         context,
                            //         subscriptionAsyncValue.subscriptions![index].id!,
                            //         subscriptionAsyncValue.subscriptions![index].status!,
                            //       );
                            //     },
                            //     child: Container(
                            //       alignment: Alignment.center,
                            //       padding: const EdgeInsets.symmetric(vertical: 5),
                            //       decoration: BoxDecoration(
                            //         border: Border.all(
                            //           width: 1.5,
                            //           color: subscriptionAsyncValue.subscriptions![index].status == true
                            //               ? KConstantColors.greenColor
                            //               : KConstantColors.darkRedColor,
                            //         ),
                            //         borderRadius: BorderRadius.circular(8),
                            //       ),
                            //       child: Text(
                            //         subscriptionAsyncValue.subscriptions![index].status == true
                            //             ? "Active"
                            //             : "Inactive",
                            //         style: KCustomTextStyle.kSemiBold(
                            //           context,
                            //           FontSize.kReguler,
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            )
        ],
      ),
    );
  }

  String getLocation(LocationModel location) {
    String address = '';
    print(address);

    if (location.streetLocation != null) {
      address += location.streetLocation ?? '';
    }
    if (location.area != null) {
      address += "," + (location.area ?? '');
    }
    if (location.city != null) {
      address += "," + (location.streetLocation ?? '');
    }
    if (location.state != null) {
      address += "," + (location.state ?? '');
    }

    print(address);

    return address;
  }

  List<ResponsiveRowColumnItem> _buildSubscriptionTableHeader(BuildContext context) {
    return [
      ResponsiveRowColumnItem(
        rowFlex: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 60,
            width: ResponsiveBreakpoints.of(context).isDesktop
                ? MediaQuery.of(context).size.width * 0.79
                : MediaQuery.of(context).size.width * 0.97,
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.yellow.shade700),
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(
                  width: ResponsiveBreakpoints.of(context).isDesktop ? 0 : 50,
                ),
                // const SizedBox(width: 10,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Subscription\nID',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Customer\nName',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Plan Name',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Plan\nDuration',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Rent Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Starting\nDate',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Expiration\nDate',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Deposit Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 30,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Location',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 20,),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Status',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'View',
                    style: TextStyle(
                        color: KConstantColors.blackColor,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ];
  }
  List<SubscriptionModel> filterOrder=[];

  Widget _buildSubscriptionList(
      BuildContext context,
      List<SubscriptionModel> subscriptionModel,
      List<LocationModel>? locationList,
      WidgetRef ref,
      ) {
    final searchQuery = useState("");
    // Filter orders based on search query
    final filteredSubscription = useMemoized(() {
      if (searchQuery.value.isEmpty) {
        // If there is no search query and no selected date, return all orders
        return subscriptionModel;
      } else {
        return (subscriptionModel).where((subscription) {
          final planName = subscription.planId?.planName?.toLowerCase()??'';
          final customerName = subscription.customerId!.firstName!.toLowerCase()+" "+subscription.customerId!.lastName!.toLowerCase();
          final query = searchQuery.value.toLowerCase();

          // Check if the order fields contain the search query
          final matchesSearch = planName.contains(query.toLowerCase()) ||
                  customerName.contains(query.toLowerCase());
          // Return true if both search and date match
          return matchesSearch;
        }).toList();
      }
    }, [searchQuery.value]);

    print(filteredSubscription);

    // TextEditingController _searchController = TextEditingController();
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(index: 13,),
          ),
        ResponsiveRowColumnItem(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              elevation: 10,
              color: Colors.white,
              child: ResponsiveRowColumnItem(
                child: ResponsiveRowColumn(
                  rowMainAxisAlignment: MainAxisAlignment.start,
                  columnCrossAxisAlignment: CrossAxisAlignment.start,
                  columnMainAxisAlignment: MainAxisAlignment.start,
                  rowMainAxisSize: MainAxisSize.max,
                  columnMainAxisSize: MainAxisSize.max,
                  layout: ResponsiveRowColumnType.COLUMN,
                  children: [

                    ResponsiveRowColumnItem(
                      child: Row(
                        children: [
                          ResponsiveRowColumnItem(
                            child: Padding(
                              padding: EdgeInsets.only(top: 20.0, left: 20.0),
                              child: Text(
                                "All Subscribed User List",
                                style: TextStyle(
                                    fontSize: 24, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          SizedBox(width: 750,),
                        ],
                      ),
                    ),
                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                     ResponsiveRowColumnItem(child:
                    Padding(
                      padding: const EdgeInsets.only(left: 15.0),
                      child: SizedBox(
                        width: ResponsiveBreakpoints.of(context).isDesktop ? MediaQuery.of(context).size.width * 0.25 : MediaQuery.of(context).size.width * 0.85,
                        height: 40,
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: "Search Orders",
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 12,
                            ),
                          ),
                          onChanged: (val) {
                            searchQuery.value = val;
                          },
                        ),
                      ),
                    ),),


                    const ResponsiveRowColumnItem(child: SizedBox(height: 15)),

                    // const ResponsiveRowColumnItem(child: SizedBox(height: 50)),
                    ..._buildSubscriptionTableHeader(context),
                    ResponsiveRowColumnItem(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.81,
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: ListView.builder(
                          itemCount: filteredSubscription.length,
                          itemBuilder: (BuildContext context, int index) {
                            final subscription = filteredSubscription[index];
                            return _buildSubscriptionRow(context, subscription, ref,locationList);
                          },
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionRow(
      BuildContext context,
      SubscriptionModel subscription,
      WidgetRef ref,
      List<LocationModel>? locationList
      ) {

    return Card(
      color: subscription.isActive == false ? Colors.red[100] : null,
      elevation: 5,
      shadowColor: Colors.yellow.shade100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            const SizedBox(
              width: 25,
            ),
            SizedBox(
              width: 60,
              child: Text(
                "${subscription.genratedSubscriptionId}",
                // "Sub-cust-1",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 30,),
            // if(subscription.customerId != null)
            SizedBox(
              width: 80,
              child: Text(
                subscription.customerId!=null ? "${subscription.customerId!.firstName} ${subscription.customerId!.lastName}" : "N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 15,),
            SizedBox(
              width: 80,
              child: Text(
                subscription.planId?.planName ?? "N/A",
                // "6 months",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 45,),
            SizedBox(
              width: 30,
              child: Text(
                subscription.planId!.planDuration?.toString() ?? "N/A",
                // "6 months",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 55,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.planId!.rentAmount?.toString() ?? "N/A",
                // "1000000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 50,),
            SizedBox(
              width: 80,
              child: Text(
                subscription.startDate?.toString().substring(0, 10) ?? "N/A",
                // "10000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 40,),
            SizedBox(
              width: 80,
              child: Text(
                subscription.endDate?.toString().substring(0, 10) ?? "N/A",
                // "1000",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 50,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.planId!.depositAmount?.toString() ?? "N/A",
                // "10",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 65,),
            SizedBox(
              width: 100,
              child: Text(
                subscription.customerId?.address != null
                    ? subscription.customerId!.address.toString()
                    : "N/A",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 40,),
            SizedBox(
              width: 50,
              child: Text(
                subscription.isActive == true
                    ? "Active"
                    : "Inactive",
                style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(width: 48,),
            SizedBox(
              child: IconButton(
                onPressed: () {
                  context.goNamed(AppRouteAdmin.viewDeposit.name,extra: subscription.customerId!.sId);
                },
                icon: Icon(Icons.remove_red_eye), // Eye icon
                color: Colors.black, // Optional: Customize color
                iconSize: 24, // Optional: Customize size
              ),
            )
            // SizedBox(
            //   width: 80,
            //   child: InkWell(
            //     onTap: () async {
            //       subscription.status = subscription.status == true ? false : true;
            //       await ref
            //           .read(subscriptionStateProvider.notifier)
            //           .toggleSubscription(context, subscription.id!, subscription.status!);
            //     },
            //     child: Container(
            //       alignment: Alignment.center,
            //       padding: const EdgeInsets.symmetric(vertical: 5),
            //       decoration: BoxDecoration(
            //         border: Border.all(
            //           width: 1.5,
            //           color: subscription.status == true
            //               ? KConstantColors.greenColor
            //               : KConstantColors.darkRedColor,
            //         ),
            //         borderRadius: BorderRadius.circular(8),
            //       ),
            //       child: Text(
            //         subscription.status == true ? "Active" : "Inactive",
            //         style: KCustomTextStyle.kSemiBold(
            //           context,
            //           FontSize.kReguler,
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
