import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/subscription_provider.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityCustomerSubscriptionHistory extends HookConsumerWidget {
  const ActivityCustomerSubscriptionHistory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subscriptionAsyncValue = ref.watch(subscriptionStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(subscriptionStateProvider.notifier).fetchSubscriptionHistory(context, ref);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop
        ? Scaffold(
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: HomeAppbar(3)),
        drawerEnableOpenDragGesture: true,
        endDrawer: customerNavDrawer(index: 3),
        backgroundColor: KConstantColors.backgroundColor,
        body: subscriptionAsyncValue.subscriptions == null
            ? const Center(
          child: CircularProgressIndicator(),
        )
            : _buildHistoryList(
            context,
            subscriptionAsyncValue.subscriptions ?? [],
            ref))
   : WillPopScope(
        onWillPop: () async {
          if (ResponsiveBreakpoints.of(context).isMobile) {
            context.pushNamed(AppRouteCustomer.homepage.name);
            return false; // prevent default back behavior
          }else{
            context.goNamed(AppRouteCustomer.homepage.name);

          }
          return true;
        },
       child : Scaffold(
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
        child: Padding(
          padding: EdgeInsets.only(top: 26), // 👈 Add top margin here
          child: HomeAppbar(3),
        ),
       ),
      drawerEnableOpenDragGesture: true,
      endDrawer: customerNavDrawer(index: 3),
      backgroundColor: KConstantColors.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 25.0, left: 15, right: 15),
            child: Text(
              "All Subscription History",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 45),
            child: ElevatedButton(
              onPressed: () {
                context.goNamed(AppRouteCustomer.transactionHistory.name);
              },
              child: const Text("Transaction History"),
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: subscriptionAsyncValue.subscriptions == null
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : subscriptionAsyncValue.subscriptions!.isEmpty
                ? const Center(
              child: Text("No Subscriptions Found"),
            )
                : Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: subscriptionAsyncValue.subscriptions!.length,
                itemBuilder: (BuildContext context, int index) {
                  final subscription =
                  subscriptionAsyncValue.subscriptions![index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),


                  child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.98,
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Plan Name - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId?.planName ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Plan Duration - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId?.planDuration ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Start Date - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.startDate.toString().substring(0, 10)}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("End Date - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.endDate.toString().substring(0, 10)}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Painting Count - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId!.paintingCount ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Deposit Amount - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId!.depositAmount ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Rent Amount - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId!.rentAmount ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("Registration Amount - ",
                                    style: TextStyle(
                                        fontSize: 16, color: Colors.black)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        "${subscription.planId!.registrationAmount ?? "N/A"}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            if (subscription.isUpcoming == true)
                              Align(
                                alignment: Alignment.center,
                                child: ElevatedButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: const Text("Confirmation"),
                                          content: const Text(
                                              "Are you sure you want to start the new subscription instantly?"),
                                          actions: [
                                            TextButton(
                                              onPressed: () {
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text("No"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                final authState =
                                                ref.read(authStateProvider);
                                                String customerId =
                                                    authState.userId ?? '';
                                                ref
                                                    .read(
                                                    subscriptionStateProvider
                                                        .notifier)
                                                    .immediateSubscription(
                                                    context, ref, customerId);
                                                Navigator.of(context).pop();
                                              },
                                              child: const Text("Yes"),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  child: const Text("Active Now"),
                                ),
                              )
                            else
                              const Align(
                                alignment: Alignment.center,
                                child: Text("N/A"),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ));
                },
              ),
            ),
          ),
        ],
      ),
       ));
  }

  String getLocation(LocationModel location) {
    String address = '';
    if (location.streetLocation != null) {
      address += location.streetLocation ?? '';
    }
    if (location.area != null) {
      address += ",${location.area ?? ''}";
    }
    if (location.city != null) {
      address += ",${location.city ?? ''}";
    }
    if (location.state != null) {
      address += ",${location.state ?? ''}";
    }
    return address;
  }

  List<ResponsiveRowColumnItem> _buildFranchiseTableHeader(BuildContext context) {
    return [
      ResponsiveRowColumnItem(
        rowFlex: 1,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            height: 80,
            width: ResponsiveBreakpoints.of(context).isDesktop
                ? MediaQuery.of(context).size.width * 0.90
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
                const SizedBox(width: 10),
                const SizedBox(
                  width: 50,
                  child: Text(
                    'Subs ID',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 40),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Plan Name',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 40),
                const SizedBox(
                  width: 100,
                  child: Text(
                    'Plan Duration',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 40),
                const SizedBox(
                  width: 110,
                  child: Text(
                    'Start Date',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 30),
                const SizedBox(
                  width: 70,
                  child: Text(
                    'End Date',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 45),
                const SizedBox(
                  width: 88,
                  child: Text(
                    'Painting Count',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 45),
                const SizedBox(
                  width: 80,
                  child: Text(
                    'Deposit Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 45),
                const SizedBox(
                  width: 90,
                  child: Text(
                    'Rent Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 45),
                const SizedBox(
                  width: 90,
                  child: Text(
                    'Registration\n Amount',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 45),
                const SizedBox(
                  width: 130,
                  child: Text(
                    'Immediate\n Subscription',
                    style: TextStyle(
                        color: KConstantColors.blackColor, fontWeight: FontWeight.bold),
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

  Widget _buildHistoryList(
      BuildContext context,
      List<SubscriptionModel> subscriptionModel,
      WidgetRef ref,
      ) {
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        ResponsiveRowColumnItem(
          child: Padding(
            padding: const EdgeInsets.only(left: 50.0, top: 8),
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.94,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const ResponsiveRowColumnItem(
                              child: Padding(
                                padding: EdgeInsets.only(top: 20.0, left: 20.0),
                                child: Text(
                                  "All Subscription History",
                                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            ResponsiveRowColumnItem(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 20.0, right: 20.0),
                                child: ElevatedButton(
                                  onPressed: () {
                                    context.goNamed(AppRouteCustomer.transactionHistory.name);
                                  },
                                  child: const Text("Transaction History"),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                      ..._buildFranchiseTableHeader(context),
                      if (subscriptionModel.isNotEmpty)
                        ResponsiveRowColumnItem(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.89,
                            height: MediaQuery.of(context).size.height * 0.64,
                            child: ListView.builder(
                              itemCount: subscriptionModel.length,
                              itemBuilder: (BuildContext context, int index) {
                                final subscription = subscriptionModel[index];
                                return _buildFranchiseRow(context, subscription, ref);
                              },
                            ),
                          ),
                        ),
                      if (subscriptionModel.isEmpty)
                        const ResponsiveRowColumnItem(
                          child: SizedBox(
                            height: 500,
                            child: Center(
                              child: Text("No Subscriptions Found"),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFranchiseRow(
      BuildContext context, SubscriptionModel subscription, WidgetRef ref) {
    final authState = ref.read(authStateProvider);
    String customerId = authState.userId ?? '';

    return SizedBox(
        width: MediaQuery.of(context).size.width*0.96 , // 👈 full width with 20px margin both sides
    child: Card(
    elevation: 5,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(5),
    ),
    margin: const EdgeInsets.symmetric(vertical: 4 , horizontal: 15),
    // child: SingleChildScrollView(
    // scrollDirection: Axis.horizontal,
    child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0 ,),
    child: SizedBox(
    width: 100,
    child: SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(

      mainAxisAlignment: MainAxisAlignment.center,
    // mainAxisSize: MainAxisSize.max,
    children: [
      SizedBox(
                width: 50,
                child: Text(
                  "${subscription.genratedSubscriptionId}",
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 35),
              SizedBox(
                width: 100,
                child: Text(
                  subscription.planId?.planName ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 70),
              SizedBox(
                width: 50,
                child: Text(
                  subscription.planId?.planDuration.toString() ?? '',
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.start,
                ),
              ),
              const SizedBox(width: 60),
              SizedBox(
                width: 80,
                child: Text(
                  subscription.startDate?.toString().substring(0, 10) ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 45),
              SizedBox(
                width: 80,
                child: Text(
                  subscription.endDate?.toString().substring(0, 10) ?? "N/A",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 45),
              SizedBox(
                width: 80,
                child: Text(
                  subscription.planId?.paintingCount.toString() ?? "",
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 60),
              if (subscription.planId!.depositAmount != null)
                SizedBox(
                  width: 80,
                  child: Text(
                    subscription.planId!.depositAmount.toString(),
                    style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                    textAlign: TextAlign.center,
                  ),
                ),
              const SizedBox(width: 10),
              SizedBox(
                width: 130,
                child: Text(
                  subscription.planId!.rentAmount.toString(),
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 40),
              SizedBox(
                width: 30,
                child: Text(
                  subscription.planId!.registrationAmount.toString(),
                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 110),
              if (subscription.isUpcoming == true)
                SizedBox(
                  width: 120,
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Confirmation"),
                            content: const Text(
                                "Are you sure you want to start the new subscription instantly?"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text("No"),
                              ),
                              TextButton(
                                onPressed: () {
                                  ref.read(subscriptionStateProvider.notifier)
                                      .immediateSubscription(context, ref, customerId);
                                  Navigator.of(context).pop();
                                },
                                child: const Text("Yes"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: const Text("Active Now"),
                  ),
                )
              else
                const SizedBox(
                  width: 120,
                  child: Text(
                    "N/A",
                    textAlign: TextAlign.center,
                  ),
                ),
              const SizedBox(width: 10),
            ],
          ),
        ),
      ),
    )));

  }
}