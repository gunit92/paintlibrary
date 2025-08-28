import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/refund_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

import '../../router/customer_routes.dart';

class ActivityCustomerTransactionHistory extends HookConsumerWidget {
  ActivityCustomerTransactionHistory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final refundAsyncValue = ref.watch(refundStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final authState = ref.watch(authStateProvider);
        String userId=authState.userId??'';

        ref.read(refundStateProvider.notifier).fetchRefund(context,ref,userId);
      });
      return null;
    }, []);

    return
      ResponsiveBreakpoints.of(context).isDesktop ?
      Scaffold(
        appBar: PreferredSize(child: HomeAppbar(11), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        drawer: customerNavDrawer(index: 11),
        backgroundColor: KConstantColors.backgroundColor,
        body: ResponsiveRowColumn(
          layout: ResponsiveRowColumnType.ROW,
          children: [
            ResponsiveRowColumnItem(
              child: Padding(
                padding: const EdgeInsets.only(top: 20.0,left: 60),
                child: Card(
                  elevation: 2,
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
                                    "Deposit Transaction History",
                                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ],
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
                            padding: const EdgeInsets.symmetric(horizontal:16.0),
                            child: Container(
                              height: 35,
                              width: MediaQuery.of(context).size.width * 0.88,
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              color: KConstantColors.lightGrey,
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: const [
                                    SizedBox(width: 30,),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Subscription ID',
                                        style: TextStyle(color:KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Name',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 80,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Amount',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 150,
                                      child: Text(
                                        'Transaction',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Details',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                    ),
                                    SizedBox(
                                      width: 180,
                                      child: Text(
                                        'Date',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ]
                              ),
                            ),
                          ),
                        ),
                        if(refundAsyncValue.refunds!=null)
                          ResponsiveRowColumnItem(
                            child: Container(
                                width: MediaQuery.of(context).size.width * 0.88,
                                height: 500,
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: ListView.builder(
                                      itemCount: refundAsyncValue.refunds!.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        return Card(
                                          child: Container(
                                            color: KConstantColors.whiteColor,
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 50,
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: Text(
                                                     refundAsyncValue.refunds![index].subscriptionId?.genratedSubscriptionId ?? "N/A",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 50,
                                                ),
                                                SizedBox(
                                                  width: 150,
                                                  child: Text(
                                                    "${refundAsyncValue.refunds?[index].customerId!.firstName} ${refundAsyncValue.refunds?[index].customerId!.lastName}",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 60,
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                  child: Text(
                                                    refundAsyncValue.refunds?[index].amount.toString() ?? "N/A",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 70,
                                                ),
                                                SizedBox(
                                                  width: 50,
                                                  child: Text(
                                                    refundAsyncValue.refunds?[index].transactionType ?? "N/A",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 100,
                                                ),
                                                SizedBox(
                                                  width: 200,
                                                  child: Text(
                                                    refundAsyncValue.refunds?[index].details ?? "N/A",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 50,
                                                ),
                                                SizedBox(
                                                  width: 230,
                                                  child: Text(
                                                    refundAsyncValue.refunds?[index].timestamp.toString().substring(0, 10) ?? "N/A",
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
                ),
              ),
            ),
          ],
        ),
      )
          :
      WillPopScope(
          onWillPop: () async {
            if (ResponsiveBreakpoints.of(context).isMobile) {
              context.pushNamed(AppRouteCustomer.customerSubscriptionHistory.name);
              return false; // prevent system back after redirect
            }
            return true; // allow default back on desktop
          },
          child: Scaffold(
        appBar: PreferredSize(child: HomeAppbar(11), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        endDrawer: adminNavDrawer(index: 15),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 25.0,left: 20),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Deposit Transaction History",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            if(refundAsyncValue.refunds != null)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: refundAsyncValue.refunds!.length,
                    itemBuilder: (BuildContext context, int index) {
                      // final feed = _getList[index];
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
                                        text: "ID - ",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black, // Label color
                                        ),
                                      ),
                                      TextSpan(
                                        text: refundAsyncValue.refunds![index].subscriptionId?.genratedSubscriptionId ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 20,
                                          // fontWeight: FontWeight.bold,
                                          color: Colors.black, // Content color
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Name - ",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "${refundAsyncValue.refunds![index].customerId!.firstName ?? "N/A"} ${refundAsyncValue.refunds?[index].customerId?.lastName ?? "N/A"}",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Amount - ",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: refundAsyncValue.refunds?[index].amount.toString() ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Transaction Type - ",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: refundAsyncValue.refunds?[index].transactionType ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Details - ",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: refundAsyncValue.refunds?[index].details ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 10),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Date - ",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: refundAsyncValue.refunds?[index].timestamp.toString().substring(0, 10) ?? "N/A",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
                ,
              ),
          ],
        ),
     ) );
  }
}