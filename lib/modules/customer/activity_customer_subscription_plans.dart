import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/subscription_model.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/customer_provider.dart';
import 'package:paint_lib/provider/subscription_provider.dart';
import 'package:paint_lib/services/razorpay_stub.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityCustomerSubscriptionPlans extends HookConsumerWidget {
  ActivityCustomerSubscriptionPlans({super.key});
  dynamic details;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subscriptionAsyncValue = ref.watch(subscriptionStateProvider);
    final myPlanAsyncValue = ref.watch(subscriptionStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(subscriptionStateProvider.notifier).fetchActiveByLocationSubscription(context, ref);
        ref.read(subscriptionStateProvider.notifier).fetchMyPlan(context, ref);
      });
      return null;
    }, []);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: ResponsiveBreakpoints.of(context).isMobile
            ? Container(
          margin: const EdgeInsets.only(top: 35), // apply margin top only on mobile
          child: HomeAppbar(2),
        )
            : HomeAppbar(2),
      ),
      drawerEnableOpenDragGesture: true,
      endDrawer: customerNavDrawer(index: 2),
      backgroundColor: KConstantColors.backgroundColor,
      body: subscriptionAsyncValue.subscriptions == null
          ? const Center(child: CircularProgressIndicator())
          : _buildCategoryList(context, subscriptionAsyncValue.subscriptions ?? [], myPlanAsyncValue.myPlans, ref),
    );
  }

  // Helper function to calculate remaining months
  int calculateRemainingMonths(DateTime? startDate, DateTime? endDate) {
    if (startDate == null || endDate == null) return 0; // Fallback if dates are null
    final now = DateTime.now();
    if (now.isAfter(endDate)) return 0; // Plan has expired
    final difference = endDate.difference(now);
    return (difference.inDays / 30).ceil(); // Approximate months remaining
  }

  Widget _buildCategoryList(
      BuildContext context,
      List<SubscriptionModel> subscriptionModel,
      SubscriptionModel? planAsyncValue,
      WidgetRef ref,
      ) {
    // Get the minimum value from the map's values
    int lowestMonthCount = planAsyncValue?.remainingPaintingCount != null &&
        planAsyncValue!.remainingPaintingCount!.isNotEmpty
        ? planAsyncValue.remainingPaintingCount!.values.reduce((a, b) => a < b ? a : b)
        : 0;

    // Calculate remaining months if not provided
    int remainingMonths = planAsyncValue?.remainingMonths ??
        calculateRemainingMonths(
          planAsyncValue?.subscription?.startDate,
          planAsyncValue?.subscription?.endDate,
        );

    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        ResponsiveRowColumnItem(
          child: Column(
            children: [
              if (planAsyncValue != null)
                Visibility(
                  visible: planAsyncValue.subscription != null && planAsyncValue.subscription?.planId != null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3), // Shadow position
                        ),
                      ],
                    ),
                    child: Card(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.80,
                        height: 130,
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Center(
                                child: Text(
                                  "My Plan${planAsyncValue.subscription?.isExpired == true ? " (Expired)" : ""}",
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(height: 5),
                              Divider(height: 5),
                              SizedBox(height: 5),
                              ResponsiveBreakpoints.of(context).isDesktop
                                  ? Row(
                                children: [
                                  SizedBox(width: 30),
                                  Row(
                                    children: [
                                      Text(
                                        "Plan Name : ",
                                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                      ),
                                      SizedBox(
                                        width: 150,
                                        child: Text(
                                          "${planAsyncValue.subscription?.planId?.planName}",
                                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 40),
                                  Row(
                                    children: [
                                      Text(
                                        "Plan Duration : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 100,
                                        child: Text(
                                          "${planAsyncValue.subscription?.planId?.planDuration} months",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 40),
                                  Row(
                                    children: [
                                      Text(
                                        "Deposit Amount : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 100,
                                        child: Text(
                                          "${planAsyncValue.subscription?.depositAmount}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 40),
                                  Row(
                                    children: [
                                      Text(
                                        "Rent : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 90,
                                        child: Text(
                                          "${planAsyncValue.subscription?.rentAmount}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 40),
                                  Row(
                                    children: [
                                      Text(
                                        "Remaining Month : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 100,
                                        child: Text(
                                          "$remainingMonths Months", // Use calculated value
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                                  : Column(
                                children: [
                                  Text(
                                    "Plan Name : ${planAsyncValue.subscription?.planId?.planName}",
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  Text(
                                    "Plan Duration : ${planAsyncValue.subscription?.planId?.planDuration} Months",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    "Deposit Amount : ${planAsyncValue.subscription?.depositAmount}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    "Rent : ${planAsyncValue.subscription?.rentAmount}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    "Remaining Month : $remainingMonths Months", // Use calculated value
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                              SizedBox(height: 20),
                              ResponsiveBreakpoints.of(context).isDesktop
                                  ? Row(
                                children: [
                                  SizedBox(width: 30),
                                  Row(
                                    children: [
                                      Text(
                                        "Start Date : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 150,
                                        child: Text(
                                          "${planAsyncValue.subscription?.startDate.toString().substring(0, 10)}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 45),
                                  Row(
                                    children: [
                                      Text(
                                        "End Date : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 100,
                                        child: Text(
                                          "${planAsyncValue.subscription?.endDate.toString().substring(0, 10)}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 70),
                                  Row(
                                    children: [
                                      Text(
                                        "Per Month Painting : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 100,
                                        child: Text(
                                          "${planAsyncValue.subscription?.planId?.paintingCount}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 22),
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Booked\nPainting",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 90,
                                        child: Text(
                                          ": ${(planAsyncValue.subscription!.planId!.paintingCount!.toInt() - lowestMonthCount).toString()}",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 27),
                                  Row(
                                    children: [
                                      Text(
                                        "Remaining Paintings : ",
                                        style: TextStyle(fontSize: 15),
                                      ),
                                      SizedBox(
                                        width: 50,
                                        child: Text(
                                          "$lowestMonthCount",
                                          style: TextStyle(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              )
                                  : Column(
                                children: [
                                  SizedBox(width: 135),
                                  Text(
                                    "Start Date : ${planAsyncValue.subscription?.startDate.toString().substring(0, 10)}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  SizedBox(width: 130),
                                  Text(
                                    "End Date : ${planAsyncValue.subscription?.endDate.toString().substring(0, 10)}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  SizedBox(width: 155),
                                  Text(
                                    "Per Month Painting : ${planAsyncValue.subscription?.planId?.paintingCount}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  SizedBox(width: 180),
                                  Text(
                                    "Booked Painting : ${planAsyncValue.totalBooked}",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                  Text(
                                    "Remaining Paintings : $lowestMonthCount",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: ResponsiveBreakpoints.of(context).isDesktop
                    ? const EdgeInsets.only(left: 40.0, top: 10)
                    : const EdgeInsets.only(left: 10, top: 0),
                child: Card(
                  elevation: 10,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.90,
                    height: planAsyncValue?.subscription != null || planAsyncValue?.subscription?.planId != null
                        ? MediaQuery.of(context).size.height * 0.70
                        : MediaQuery.of(context).size.height * 0.89,
                    child: ResponsiveRowColumn(
                      layout: ResponsiveRowColumnType.COLUMN,
                      rowMainAxisAlignment: MainAxisAlignment.start,
                      columnCrossAxisAlignment: CrossAxisAlignment.start,
                      columnMainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ResponsiveRowColumnItem(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20.0, left: 20.0),
                            child: Text(
                              "All Subscription Plans",
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const ResponsiveRowColumnItem(child: SizedBox(height: 15)),
                        ResponsiveRowColumnItem(
                          child: SizedBox(
                            width: double.infinity,
                            height: planAsyncValue?.subscription != null || planAsyncValue?.subscription?.planId != null
                                ? MediaQuery.of(context).size.height * 0.59
                                : MediaQuery.of(context).size.height * 0.75,
                            child: GridView.builder(
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: ResponsiveBreakpoints.of(context).isDesktop ? 3 : 1,
                                childAspectRatio: ResponsiveBreakpoints.of(context).isDesktop ? 0.81 : 0.7,
                              ),
                              itemCount: subscriptionModel.length,
                              itemBuilder: (BuildContext context, int index) {
                                final subscription = subscriptionModel[index];
                                return _buildSubscriptionCard(
                                  subscriptionModel,
                                  context,
                                  subscription,
                                  planAsyncValue,
                                  ref,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSubscriptionCard(
      List<SubscriptionModel> subscriptions,
      BuildContext context,
      SubscriptionModel plan,
      SubscriptionModel? planAsyncValue,
      WidgetRef ref,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 5,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 200,
                padding: const EdgeInsets.symmetric(
                  vertical: 4.0,
                  horizontal: 12.0,
                ),
                decoration: BoxDecoration(
                  color: KConstantColors.primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12.0),
                    bottomRight: Radius.circular(12.0),
                  ),
                ),
                child: Text(
                  plan.planName.toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(
                    Icons.currency_rupee,
                    size: 24,
                    color: Colors.black87,
                  ),
                  Text(
                    plan.rentAmount.toString(),
                    style: const TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 4),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Duration",
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      "${plan.planDuration} months",
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Deposit",
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      plan.depositAmount.toString(),
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Registration Fee",
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      plan.registrationAmount.toString(),
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Painting Count",
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      plan.paintingCount.toString(),
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        plan.subscriptionDescription.toString(),
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Colors.black54,
                        ),
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (planAsyncValue == null)
                ElevatedButton(
                  onPressed: () async {
                    String customerId = ref.read(authStateProvider).userId!;
                    details = await ref.read(customerStateProvider.notifier).subscribePlan(context, customerId, plan.id.toString());
                    Future.delayed(Duration(seconds: 0)).then((val) {
                      print(details);
                      if (details != null) {
                        print(details);
                        gotoWebPayment(details['amount'], ref, context);
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KConstantColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    "Get Plan",
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              if (planAsyncValue != null)
                ElevatedButton(
                  onPressed: () async {
                    String customerId = ref.read(authStateProvider).userId!;
                    details = await ref.read(customerStateProvider.notifier).subscribePlan(context, customerId, plan.id.toString());
                    Future.delayed(Duration(seconds: 0)).then((val) {
                      print(details);
                      if (details != null) {
                        print(details);
                        gotoWebPayment(details['amount'], ref, context);
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: KConstantColors.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(
                    "Renew Plan",
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void gotoWebPayment(int rentAmount, WidgetRef ref, BuildContext context) {
    final String orderId = details['orderId'];

    print(orderId);
    final razorpayService = RazorpayService(
      onSuccessCallback: (response) {
        print("Payment Successful: ${response.paymentId}");
        Fluttertoast.showToast(msg: "Payment Success", timeInSecForIosWeb: 3);

        print(response);
        print(response.paymentId);
        print(response.orderId);
        print(response.signature);

        var customerId = ref.read(authStateProvider).userId;
        ref.read(customerStateProvider.notifier).verifyPayment(
          context,
          details['orderId'],
          response.paymentId.toString(),
          response.signature.toString(),
          customerId.toString(),
          details['planDetails']['_id'],
        );
      },
    );

    razorpayService.openPayment({
      'key': 'rzp_live_WXERThoNGksNTL',
          'amount': rentAmount,
          'order_id': orderId,
          'name': "Paintlib",
          'payment_capture': 1,
          'description': 'Subscription Plan',
          'prefill': {'contact':details['mob_no'], 'email': details['email']},
          'external': {
            'wallets': ['paytm']
          }
    });

    razorpayService.on("payment.success", (response) {
      print("Payment Successful: ${response.paymentId}");
      Fluttertoast.showToast(msg: "Payment Success", timeInSecForIosWeb: 3);

      print(response);
      print(response.paymentId);
      print(response.orderId);
      print(response.signature);
      var customerId = ref.read(authStateProvider).userId;
      ref.read(customerStateProvider.notifier).verifyPayment(
        context,
        details['orderId'],
        response.paymentId.toString(),
        response.signature.toString(),
        customerId.toString(),
        details['planDetails']['_id'],
      );
    });
  }

  void showAlertDialog(BuildContext context, String title, String message) {
    Widget continueButton = ElevatedButton(
      child: const Text("Continue"),
      onPressed: () {},
    );
    AlertDialog alert = AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        continueButton,
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}