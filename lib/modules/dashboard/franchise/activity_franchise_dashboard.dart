import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/provider/dashboard_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityFranchiseDashboard extends HookConsumerWidget {
  const ActivityFranchiseDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final dashboardAsyncValue = ref.watch(dashboardStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(dashboardStateProvider.notifier).fetchFranchiseDashboard(context,ref);
      });
      return null;
    }, []);

    return ResponsiveBreakpoints.of(context).isDesktop ? Scaffold(
      appBar: PreferredSize(
          child: OtherCustomAppBar(0), preferredSize: const Size.fromHeight(50)),


      drawerEnableOpenDragGesture: true,
      drawer:  franchiseNavDrawer(index: 0),
      endDrawer: franchiseNavDrawer(index: 0),
      backgroundColor: KConstantColors.backgroundColor,
      body: SizedBox(
        width: double.infinity,
        child: ResponsiveRowColumn(
          layout: ResponsiveRowColumnType.ROW,
          children: [
            if(ResponsiveBreakpoints.of(context).isDesktop)
               ResponsiveRowColumnItem(
                child: franchiseNavDrawer(index: 0),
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
                        "Welcome To Franchise Owner Dashboard",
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
                        height: 35,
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
                              SizedBox(
                                width: 80,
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
                                width: 150,
                                child: Text(
                                  'Customer Name',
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
                                  'Pickup Location',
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
                                  'Delivery Location',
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
                              SizedBox(
                                width: 130,
                                child: Text(
                                  'Status',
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
                              itemCount: dashboardAsyncValue.dashboards?.length ?? 0,
                              itemBuilder: (BuildContext context, int index) {
                                // final deli = _getList[index];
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
                                        SizedBox(
                                          width: 80,
                                          child: Text(
                                              dashboardAsyncValue.dashboards?[index].productId ?? "N/A",
                                              textAlign: TextAlign.center),
                                        ),
                                        SizedBox(
                                          width: 150,
                                          child: Text(
                                              dashboardAsyncValue.dashboards?[index].customerName ?? "N/A",
                                              textAlign: TextAlign.center
                                          ),
                                        ),
                                        SizedBox(
                                          width: 100,
                                          child: Text(
                                              dashboardAsyncValue.dashboards?[index].pickupLocation ?? "N/A",
                                              textAlign: TextAlign.center),
                                        ),
                                        SizedBox(
                                          width: 100,
                                          child: Text(
                                              dashboardAsyncValue.dashboards?[index].deliveryLocation ?? "N/A",
                                              textAlign: TextAlign.center
                                          ),
                                        ),
                                        SizedBox(
                                          width: 130,
                                          child: Image.network(
                                            ApiConfig.imageUrl+dashboardAsyncValue.dashboards![index].productImage.toString(),
                                            width: 100,
                                            height: 100,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 130,
                                          child: Text(
                                              dashboardAsyncValue.dashboards?[index].paintingDamageStatus ?? "N/A",
                                              textAlign: TextAlign.center
                                          ),
                                        ),
                                        SizedBox(
                                          width: 130,
                                          child: Text(
                                              "Active",
                                              textAlign: TextAlign.center
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ))),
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
          child: OtherCustomAppBar(0)),
      drawerEnableOpenDragGesture: true,
      endDrawer: franchiseNavDrawer(index: 0),
      backgroundColor: KConstantColors.backgroundColor,
      body: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 25.0, left: 15),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Welcome To Franchise Owner Dashboard",
                  style:
                  TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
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
                                            "Order ID: ${dashboardAsyncValue.dashboards![index].orderId ?? "N/A"}",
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
                                      "Product ID: ${dashboardAsyncValue.dashboards![index].productId ?? "N/A"}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "Customer Name: ${dashboardAsyncValue.dashboards![index].customerName ?? "N/A"}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "Pickup Location: ${dashboardAsyncValue.dashboards![index].pickupLocation ?? "N/A"}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "Delivery Location: ${dashboardAsyncValue.dashboards![index].deliveryLocation ?? "N/A"}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      "Painting Damage Details: ${dashboardAsyncValue.dashboards![index].paintingDamageStatus ?? "N/A"}",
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
                                        Text("Status : Active"),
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
                  )
              ),
            ),
          ]
      ),
    );
  }
}
