import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/refund_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityAdminViewDeposit extends HookConsumerWidget {
  ActivityAdminViewDeposit({super.key,required this.userId});
  String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    TextEditingController amountController = TextEditingController();
    TextEditingController dmgAmountController = TextEditingController();
    TextEditingController reasonController = TextEditingController();

    final refundAsyncValue = ref.watch(refundStateProvider);
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(refundStateProvider.notifier).fetchRefund(context,ref,userId);
      });
      return null;
    }, []);

    return
      ResponsiveBreakpoints.of(context).isDesktop ?
      Scaffold(
        appBar: PreferredSize(child: CustomAppBar(15), preferredSize: Size.fromHeight(50)),
        drawerEnableOpenDragGesture: true,
        drawer: adminNavDrawer(index: 11),
        backgroundColor: KConstantColors.backgroundColor,
        body: ResponsiveRowColumn(
          layout: ResponsiveRowColumnType.ROW,
          children: [
            if(ResponsiveBreakpoints.of(context).isDesktop)
              ResponsiveRowColumnItem(
                child: adminNavDrawer(index: 11),
              ),
            ResponsiveRowColumnItem(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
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
                              width: MediaQuery.of(context).size.width * 0.45,
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              color: KConstantColors.lightGrey,
                              child: Row(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: const [
                                    SizedBox(width: 10,),
                                    SizedBox(
                                      width: 50,
                                      child: Text(
                                        'ID',
                                        style: TextStyle(color:KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(width: 30,),
                                    SizedBox(
                                      width: 50,
                                      child: Text(
                                        'Name',
                                        style: TextStyle(color:KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(width: 20,),
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        'Amount',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    // SizedBox(width: 10,),
                                    SizedBox(
                                      width: 100,
                                      child: Text(
                                        'Transaction Type',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(width: 65,),
                                    SizedBox(
                                      width: 80,
                                      child: Text(
                                        'Details',
                                        style: TextStyle(color: KConstantColors.blackColor,fontWeight: FontWeight.bold),textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(width: 105,),
                                    SizedBox(
                                      width: 80,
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
                                width: MediaQuery.of(context).size.width * 0.47,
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
                                                  width: 80,
                                                  child: Text(
                                                      refundAsyncValue.refunds![index].subscriptionId?.genratedSubscriptionId ?? "N/A"
                                                  ),
                                                ),
                                                SizedBox(
                                                    width: 100,
                                                    child: Text(
                                                        "${refundAsyncValue.refunds?[index].customerId!.firstName} ${refundAsyncValue.refunds?[index].customerId!.lastName}"
                                                    )
                                                ),
                                                SizedBox(
                                                  width: 65,
                                                  child: Text(
                                                      refundAsyncValue.refunds?[index].amount.toString() ?? "N/A"
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 80,
                                                  child: Text(
                                                      refundAsyncValue.refunds?[index].transactionType ?? "N/A"
                                                  ),
                                                ),
                                                SizedBox(width: 10,),
                                                SizedBox(
                                                  width: 230,
                                                  child: Text(
                                                      refundAsyncValue.refunds?[index].details ?? "N/A"
                                                  ),
                                                ),
                                                SizedBox(width: 10,),
                                                SizedBox(
                                                  width: 80,
                                                  child: Text(
                                                      refundAsyncValue.refunds?[index].timestamp.toString().substring(0,10) ?? "N/A"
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
            ResponsiveRowColumnItem(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 200,
                    width: MediaQuery.of(context).size.width * 0.30,
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title
                            Text(
                              "Refund",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Refund Amount Input
                            TextFormField(
                              controller: amountController,
                              maxLines: 1, // Changed from 5 to 1 since it's an amount
                              keyboardType: TextInputType.number, // For numeric input
                              decoration: InputDecoration(
                                hintText: "Enter the refund amount",
                                hintStyle: TextStyle(color: Colors.grey[400]),
                                labelText: "Refund Amount",
                                labelStyle: TextStyle(color: Colors.grey[700]),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                              ),
                              style: const TextStyle(fontSize: 16),
                            ),
                            // Optional: Add a submit button
                            const Spacer(),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Show the confirmation dialog
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext dialogContext) {
                                      return AlertDialog(
                                        title: const Text("Confirm Refund"),
                                        content: const Text("Are you sure you want to process this refund?"),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        actions: [
                                          // No Button
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(dialogContext).pop(); // Close the dialog
                                            },
                                            child: const Text(
                                              "No",
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                          ),
                                          // Yes Button
                                          TextButton(
                                            onPressed: () {
                                              String amount = dmgAmountController.text.trim();

                                              if (amount.isEmpty) {
                                                Fluttertoast.showToast(
                                                  msg: "Please enter the refund amount.",
                                                  toastLength: Toast.LENGTH_LONG,
                                                  gravity: ToastGravity.BOTTOM,
                                                  backgroundColor: Colors.red,
                                                  textColor: Colors.white,
                                                  fontSize: 16.0,
                                                );
                                                return;
                                              }
                                              // Call the refund API when Yes is pressed
                                              ref.read(refundStateProvider.notifier).refundDeposits(
                                                context,
                                                ref,
                                                userId,
                                                "refund",
                                                amountController.text,
                                                "reason",
                                              );
                                              // Fetch updated data after 1 second
                                              Future.delayed(const Duration(seconds: 1)).then((value) {
                                                ref.read(refundStateProvider.notifier).fetchRefund(context, ref, userId);
                                              });

                                              Navigator.of(dialogContext).pop(); // Close the dialog
                                            },
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(color: Theme.of(context).primaryColor),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text("Submit Refund"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 300,
                    width: MediaQuery.of(context).size.width * 0.30,
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title
                            Text(
                              "Damage",
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Deduction Amount Input
                            TextFormField(
                              controller: dmgAmountController,
                              maxLines: 1,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: "Enter deduction amount",
                                hintStyle: TextStyle(color: Colors.grey[400]),
                                labelText: "Deduction Amount",
                                labelStyle: TextStyle(color: Colors.grey[700]),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                              ),
                              style: const TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 16),
                            // Reason for Deduction Input
                            TextFormField(
                              controller: reasonController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                hintText: "Enter reason for deduction",
                                hintStyle: TextStyle(color: Colors.grey[400]),
                                labelText: "Reason for Deduction",
                                labelStyle: TextStyle(color: Colors.grey[700]),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Colors.grey[300]!),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                              ),
                              style: const TextStyle(fontSize: 16),
                            ),
                            const Spacer(),
                            // Submit Button
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext dialogContext) {
                                      return AlertDialog(
                                        title: const Text("Confirm Deduction"),
                                        content: const Text("Are you sure you want to process this Deduction?"),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        actions: [
                                          // No Button
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(dialogContext).pop(); // Close the dialog
                                            },
                                            child: const Text(
                                              "No",
                                              style: TextStyle(color: Colors.grey),
                                            ),
                                          ),
                                          // Yes Button
                                          TextButton(
                                            onPressed: () {
                                              String amount = dmgAmountController.text.trim();
                                              String reason = reasonController.text.trim();

                                              if (amount.isEmpty) {
                                                Fluttertoast.showToast(
                                                  msg: "Please enter the deduction amount.",
                                                  toastLength: Toast.LENGTH_LONG,
                                                  gravity: ToastGravity.BOTTOM,
                                                  backgroundColor: Colors.red,
                                                  textColor: Colors.white,
                                                  fontSize: 16.0,
                                                );
                                                return;
                                              }

                                              if (reason.isEmpty) {
                                                Fluttertoast.showToast(
                                                  msg: "Please enter a reason for deduction.",
                                                  toastLength: Toast.LENGTH_LONG,
                                                  gravity: ToastGravity.BOTTOM,
                                                  backgroundColor: Colors.red,
                                                  textColor: Colors.white,
                                                  fontSize: 16.0,
                                                );
                                                return;
                                              }
                                              // Call the refund API when Yes is pressed
                                              ref.read(refundStateProvider.notifier).refundDeposits(
                                                context,
                                                ref,
                                                userId,
                                                "damage",
                                                dmgAmountController.text,
                                                reasonController.text,
                                              );
                                              // Fetch updated data after 1 second
                                              Future.delayed(const Duration(seconds: 1)).then((value) {
                                                ref.read(refundStateProvider.notifier).fetchRefund(context, ref, userId);
                                              });

                                              Navigator.of(dialogContext).pop(); // Close the dialog
                                            },
                                            child: Text(
                                              "Yes",
                                              style: TextStyle(color: Theme.of(context).primaryColor),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text("Submit Damage"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      )
          :
      Scaffold(
        appBar: PreferredSize(child: CustomAppBar(15), preferredSize: Size.fromHeight(50)),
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
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Refund"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  controller: amountController,
                                  maxLines: 1,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: "Enter the refund amount",
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    labelText: "Refund Amount",
                                    labelStyle: TextStyle(color: Colors.grey[700]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                  ),
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  String amount = amountController.text.trim();

                                  if (amount.isEmpty) {
                                    Fluttertoast.showToast(
                                      msg: "Please enter the refund amount.",
                                      toastLength: Toast.LENGTH_LONG,
                                      gravity: ToastGravity.BOTTOM,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0,
                                    );
                                    return;
                                  }
                                  ref.read(refundStateProvider.notifier).refundDeposits(
                                    context,
                                    ref,
                                    userId,
                                    "refund",
                                    amountController.text,
                                    "reason",
                                  );
                                  Future.delayed(const Duration(seconds: 1)).then((value) {
                                    ref.read(refundStateProvider.notifier).fetchRefund(context, ref, userId);
                                  });

                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  "Submit",
                                  style: TextStyle(color: Theme.of(context).primaryColor),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text("Refund")
                ),
                ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Damage Deduction"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextFormField(
                                  controller: dmgAmountController,
                                  maxLines: 1,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: "Enter deduction amount",
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    labelText: "Deduction Amount",
                                    labelStyle: TextStyle(color: Colors.grey[700]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                  ),
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 16),
                                TextFormField(
                                  controller: reasonController,
                                  maxLines: 3,
                                  decoration: InputDecoration(
                                    hintText: "Enter reason for deduction",
                                    hintStyle: TextStyle(color: Colors.grey[400]),
                                    labelText: "Reason for Deduction",
                                    labelStyle: TextStyle(color: Colors.grey[700]),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey[300]!),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                                    ),
                                    filled: true,
                                    fillColor: Colors.grey[50],
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                  ),
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  String amount = dmgAmountController.text.trim();
                                  String reason = reasonController.text.trim();

                                  if (amount.isEmpty) {
                                    Fluttertoast.showToast(
                                      msg: "Please enter the deduction amount.",
                                      toastLength: Toast.LENGTH_LONG,
                                      gravity: ToastGravity.BOTTOM,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0,
                                    );
                                    return;
                                  }

                                  if (reason.isEmpty) {
                                    Fluttertoast.showToast(
                                      msg: "Please enter a reason for deduction.",
                                      toastLength: Toast.LENGTH_LONG,
                                      gravity: ToastGravity.BOTTOM,
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      fontSize: 16.0,
                                    );
                                    return;
                                  }

                                  ref.read(refundStateProvider.notifier).refundDeposits(
                                    context,
                                    ref,
                                    userId,
                                    "damage",
                                    dmgAmountController.text,
                                    reasonController.text,
                                  );
                                  Future.delayed(const Duration(seconds: 1)).then((value) {
                                    ref.read(refundStateProvider.notifier).fetchRefund(context, ref, userId);
                                  });

                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  "Submit",
                                  style: TextStyle(color: Theme.of(context).primaryColor),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Text("Deduct")
                ),
              ],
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
                                        text: refundAsyncValue.refunds?[index].customerId!.custId ?? "N/A",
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
      );
  }
}