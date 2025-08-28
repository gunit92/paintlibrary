import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/franchise_delivery_boy_provider.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/widgets/DeliveryCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/deliveryNavDrawer.dart';
import 'package:qr_code_dart_scan/qr_code_dart_scan.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityDeliveryDeliveredOrdersDetails extends HookConsumerWidget {
  final OrdersModel orders;

  const ActivityDeliveryDeliveredOrdersDetails({super.key, required this.orders});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : deliveryNavDrawer(index: 2),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: DeliveryCustomAppBar(2),
      ),
      body: _buildBody(context, orders, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, OrdersModel orders, WidgetRef ref) {

    final List<Widget> textInfoWidgets = [
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Product ID",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(
              width: 110, child: Text("${orders.products!.first.productId!.productId}")
          ),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Product Name",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text("${orders.products!.first.productId!.title}")),
        ],
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: NeverScrollableScrollPhysics(),
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? 150
                  : 110,
              child: Text(
                "Painting Code",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text("${orders.products!.first.paintings!.first.paintingId!.paintingId}")),
          ],
        ),
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Painting Category",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text("${orders.products!.first.productId!.category['category_name']}")),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Painting Type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text("${orders.products!.first.productId!.paintingType}")),
        ],
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? 150
                  : 110,
              child: Text(
                "Canvas Type",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text("${orders.products!.first.productId!.canvaType}")),
          ],
        ),
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Size",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text("${orders.products!.first.productId!.size}")),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Frame Type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text("${orders.products!.first.productId!.frameType}")),
        ],
      ),
      SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop
                  ? 150
                  : 110,
              child: Text(
                "Artist Name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 150, child: Text("${orders.products!.first.productId!.artist}")),
          ],
        ),
      ),
    ];
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: deliveryNavDrawer(index: 2),
          ),
        ResponsiveRowColumnItem(
          child: ResponsiveRowColumn(
            layout: ResponsiveRowColumnType.COLUMN,
            columnMainAxisSize: MainAxisSize.max,
            children: [
              ResponsiveRowColumnItem(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.89,
                  width: ResponsiveBreakpoints.of(context).isDesktop
                      ? MediaQuery.of(context).size.width * 0.80
                      : MediaQuery.of(context).size.width,
                  child: Card(
                    color: Colors.white,
                    elevation: 10,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const SizedBox(
                                width: 16,
                              ),
                              const Text(
                                "Delivered Order Detail",
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ResponsiveRowColumn(
                              layout: ResponsiveRowColumnType.COLUMN,
                              children: [
                                ResponsiveRowColumnItem(
                                    child:Column(
                                      children: [
                                        ResponsiveRowColumn(
                                          layout: ResponsiveBreakpoints.of(context).isDesktop? ResponsiveRowColumnType.ROW :  ResponsiveRowColumnType.COLUMN,
                                          children: [
                                            ResponsiveRowColumnItem(
                                              child: Card(
                                                elevation: 5,
                                                child: Container(
                                                  // decoration: BoxDecoration(
                                                  //   color: Colors.black12,
                                                  //   border: Border.all(
                                                  //       width: 4,
                                                  //       color: Colors.black54),
                                                  // ),
                                                  width: ResponsiveBreakpoints.of(context).isDesktop
                                                      ? MediaQuery.of(context).size.width * 0.18
                                                      : MediaQuery.of(context).size.width * 0.50,

                                                  height: 200,
                                                  child: Padding(
                                                    padding:
                                                    const EdgeInsets.only(
                                                        left: 12, right: 12),
                                                    child: Center(
                                                      child: CarouselSlider(
                                                        options: CarouselOptions(
                                                            height: 195,
                                                            viewportFraction:
                                                            1.0),
                                                        items: orders.products!.first.productId!.images!
                                                            .map((item) => Center(
                                                          child: Image
                                                              .network(
                                                            ApiConfig
                                                                .imageUrl +
                                                                item,
                                                            fit: BoxFit
                                                                .cover,
                                                            width: 250,
                                                          ),
                                                        ))
                                                            .toList(),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            ResponsiveRowColumnItem(
                                              child: const SizedBox(
                                                width: 8,
                                              ),
                                            ),
                                            ResponsiveRowColumnItem(
                                              child: Card(
                                                elevation: 5,
                                                shadowColor: Colors.grey,
                                                child: Container(
                                                  width: ResponsiveBreakpoints.of(context).isDesktop
                                                      ? MediaQuery.of(context).size.width * 0.58
                                                      : MediaQuery.of(context).size.width,
                                                  height: 200,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    children: [
                                                      Padding(
                                                        padding: const EdgeInsets
                                                            .symmetric(
                                                            horizontal: 8),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                          children: [
                                                            Flexible(
                                                              child: Text(
                                                                orders.products!.first.productId!.title.toString(),
                                                                style:
                                                                const TextStyle(
                                                                  fontSize: 22,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 20,
                                                            ),
                                                            Text(
                                                              "Order ID : ${orders.id}",
                                                              style: TextStyle(
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .w700),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                      const Divider(
                                                        color: Colors.blueGrey,
                                                      ),
                                                      const SizedBox(
                                                        height: 2,
                                                      ),
                                                      Padding(
                                                        padding: const EdgeInsets
                                                            .symmetric(
                                                            horizontal: 8),
                                                        child: SingleChildScrollView(
                                                          scrollDirection: Axis.horizontal,
                                                          child: SizedBox(
                                                            // color: Colors.amber,
                                                            height: MediaQuery.of(context).size.height * 0.148,
                                                            width: ResponsiveBreakpoints.of(context).isDesktop
                                                                ? MediaQuery.of(context).size.width * 0.55
                                                                : MediaQuery.of(context).size.width * 1.3,
                                                            child: GridView.builder(
                                                                shrinkWrap: true,
                                                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                                                    mainAxisExtent:
                                                                    18,
                                                                    crossAxisCount:
                                                                    ResponsiveBreakpoints.of(context).isDesktop ? 3 : 2,
                                                                    mainAxisSpacing:
                                                                    1,
                                                                    crossAxisSpacing:
                                                                    1,
                                                                    childAspectRatio:
                                                                    1),
                                                                itemCount:
                                                                textInfoWidgets
                                                                    .length,
                                                                itemBuilder:
                                                                    (BuildContext
                                                                context,
                                                                    int index) {
                                                                  return textInfoWidgets[
                                                                  index];
                                                                }),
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
                                        const SizedBox(
                                          height: 25,
                                        ),
                                      ],
                                    )
                                ),
                                ResponsiveRowColumnItem(
                                  child: ResponsiveRowColumn(
                                    layout: ResponsiveBreakpoints.of(context).isDesktop
                                        ? ResponsiveRowColumnType.ROW
                                        : ResponsiveRowColumnType.COLUMN,
                                    children: [
                                      ResponsiveRowColumnItem(
                                        child: SizedBox(
                                          width: ResponsiveBreakpoints.of(context).isDesktop
                                              ? MediaQuery.of(context).size.width * 0.18
                                              : MediaQuery.of(context).size.width * 0.90,
                                          child: Card(
                                            elevation: 5,
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                              child: Column(
                                                children: [
                                                  Text(
                                                    "Franchise",
                                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                  ),
                                                  Divider(
                                                    height: 5,
                                                    // color: Colors.red,
                                                  ),
                                                  SizedBox(height: 5),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          "Owner name",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: 10,
                                                          child: Text(
                                                            ":",
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                          )),
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                            "${orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.firstName} ${orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.lastName}"),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 5),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          "Location",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: 10,
                                                          child: Text(
                                                            ":",
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                          )),
                                                      SizedBox(
                                                        width: ResponsiveBreakpoints.of(context).isDesktop
                                                            ? 110
                                                            : MediaQuery.of(context).size.width * 0.50,
                                                        child: Text(
                                                            "${orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.location!.area} - ${orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.location!.pinCode}"),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      ResponsiveRowColumnItem(
                                        child: SizedBox(
                                          width: ResponsiveBreakpoints.of(context).isDesktop
                                              ? MediaQuery.of(context).size.width * 0.33
                                              : MediaQuery.of(context).size.width * 0.90,
                                          child: Card(
                                            elevation: 5,
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                              child: Column(
                                                children: [
                                                  Text(
                                                    "Customer",
                                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                  ),
                                                  Divider(
                                                    height: 5,
                                                    // color: Colors.red,
                                                  ),
                                                  SizedBox(height: 5),
                                                  SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Column(
                                                      children: [
                                                        Row(
                                                          children: [
                                                            SizedBox(
                                                              width: 60,
                                                              child: Text(
                                                                "Name",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                width: 10,
                                                                child: Text(
                                                                  ":",
                                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                                )),
                                                            SizedBox(
                                                              width: 110,
                                                              child: Text(
                                                                  "${orders.userId!.firstName} ${orders.userId!.lastName}"
                                                              ),
                                                            ),
                                                            SizedBox(width: 20),
                                                            SizedBox(
                                                              width: 90,
                                                              child: Text(
                                                                "Phone Number",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                width: 10,
                                                                child: Text(
                                                                  ":",
                                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                                )),
                                                            SizedBox(
                                                              width: 110,
                                                              child: Text("${orders.userId!.mobNo}"),
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(height: 5),
                                                        Row(
                                                          crossAxisAlignment: CrossAxisAlignment.start,
                                                          children: [
                                                            SizedBox(
                                                              width: 60,
                                                              child: Text(
                                                                "Address",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                width: 10,
                                                                child: Text(
                                                                  ":",
                                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                                )),
                                                            SizedBox(
                                                              width: 110,
                                                              child: Text(
                                                                  "${orders.userId!.address}"),
                                                            ),
                                                            SizedBox(width: 20),
                                                            SizedBox(
                                                              width: 90,
                                                              child: Text(
                                                                "Email",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                                width: 10,
                                                                child: Text(
                                                                  ":",
                                                                  style: TextStyle(fontWeight: FontWeight.bold),
                                                                )),
                                                            SizedBox(
                                                              width: 110,
                                                              child: Text("${orders.userId!.email}"),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      ResponsiveRowColumnItem(
                                        child: SizedBox(
                                          width: ResponsiveBreakpoints.of(context).isDesktop
                                              ? MediaQuery.of(context).size.width * 0.18
                                              : MediaQuery.of(context).size.width * 0.90,
                                          child: Card(
                                            elevation: 5,
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                              child: Column(
                                                children: [
                                                  Text(
                                                    "Date",
                                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                  ),
                                                  Divider(
                                                    height: 5,
                                                    // color: Colors.red,
                                                  ),
                                                  SizedBox(height: 5),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          "Delivery Date",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: 10,
                                                          child: Text(
                                                            ":",
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                          )),
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          "${DateTime.parse(orders.products!.first.bookingDate.toString()).toIso8601String().split('T')[0]}",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(height: 5),
                                                  Row(
                                                    children: [
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          "Return Date",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: 10,
                                                          child: Text(
                                                            ":",
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                          )),
                                                      SizedBox(
                                                        width: 110,
                                                        child: Text(
                                                          orders.products?.first.bookingEndDate != null
                                                              ? "${DateTime.parse(orders.products!.first.bookingEndDate.toString()).toIso8601String().split('T')[0]}"
                                                              : "N/A",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                ResponsiveRowColumnItem(
                                  child: const SizedBox(
                                    height: 25,
                                  ),
                                ),
                                ResponsiveRowColumnItem(
                                  child: ResponsiveRowColumn(
                                    layout: ResponsiveBreakpoints.of(context).isDesktop
                                        ? ResponsiveRowColumnType.ROW
                                        : ResponsiveRowColumnType.COLUMN,
                                    children: [
                                      ResponsiveRowColumnItem(
                                        child: SizedBox(
                                          width: ResponsiveBreakpoints.of(context).isDesktop
                                              ? MediaQuery.of(context).size.width * 0.18
                                              : MediaQuery.of(context).size.width * 0.90,
                                          child: Card(
                                            elevation: 5,
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                              child: Column(
                                                children: [
                                                  Text(
                                                    "Delivery Boy Name : ",
                                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                  ),
                                                  SizedBox(height: 5),
                                                  Text(
                                                    "${orders.assignedDeliveryBoy!.firstName} ${orders.assignedDeliveryBoy!.lastName}",
                                                    style: TextStyle(fontSize: 16),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                ResponsiveRowColumnItem(
                                  child: const SizedBox(
                                    height: 25,
                                  ),
                                ),
                                ResponsiveBreakpoints.of(context).isDesktop ? ResponsiveRowColumnItem(child: SizedBox())
                                    :ResponsiveRowColumnItem(
                                    child: SizedBox(
                                      // width: MediaQuery.of(context).size.width * 0.90,
                                      child: Visibility(
                                        visible: orders.status != "Received" &&  orders.status != "Out for Delivery",
                                        child: ElevatedButton(
                                          onPressed: () {
                                            Result? currentResult;
                                            showDialog(
                                              context: context, builder: (BuildContext context) {
                                              final QRCodeDartScanController _controller = QRCodeDartScanController();
                                              return Column(
                                                children: [
                                                  QRCodeDartScanView(
                                                    controller: _controller,
                                                    scanInvertedQRCode: true,
                                                    typeScan: TypeScan.live,
                                                    onCapture: (Result result) {
                                                      // do anything with result
                                                      currentResult = result;
                                                      // result.text;
                                                      // result.rawBytes;
                                                      // result.resultPoints;
                                                      // // result.format;
                                                      // result.numBits;
                                                      // result.resultMetadata;
                                                      // result.time;
                                                      // print(result.text);
                                                      // print(result.rawBytes);
                                                      // print(result.resultPoints);
                                                      // print(result.numBits);
                                                      // print(result.resultMetadata);

                                                      final authState = ref.watch(authStateProvider);
                                                      String id=authState.userId??'';

                                                      if(currentResult != null && currentResult!.text ==  orders.products!.first.paintings!.first.paintingId!.id.toString()){
                                                        ref.read(franchiseDeliveryBoyStateProvider.notifier).scanQrCode(
                                                            context,
                                                            ref,
                                                            orders.orderId.toString(),
                                                            id,
                                                            orders.products!.first.paintings!.first.paintingId!.id.toString(),
                                                            result.text);
                                                        Navigator.pop(context);
                                                        if(orders.status == "Delivered")
                                                          showDialog(context: context, builder: (BuildContext context) {
                                                            return AlertDialog(
                                                              content: Text("QR Code scanned successfully"),
                                                              actions: [
                                                                ElevatedButton(
                                                                    onPressed: (){
                                                                      Navigator.pop(context);
                                                                      Navigator.pop(context);
                                                                      ref.read(ordersStateProvider.notifier).fetchDeliveryDeliveredOrders(context,ref);
                                                                    }, child: Text("OK"))
                                                              ],
                                                            );
                                                          },
                                                          );
                                                      }else{
                                                        Fluttertoast.showToast(msg: "QR Code does not match");
                                                      }
                                                    },
                                                  ),
                                                ],
                                              );
                                            },
                                            );
                                            // print("Working");
                                          },
                                          child: Text("Scan QR Code"),
                                        ),
                                      ),
                                    ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}


class ProductDetailsDataSource extends DataGridSource {
  ProductDetailsDataSource({required List<PaintingModel> paintings}) {
    const List<String> status=[
      'Active','Lost','Not in Use'
    ];
    _productData = List.generate(paintings.length, (index) {
      return DataGridRow(
          cells: [
            DataGridCell<String>(
                columnName: 'paintingcode', value: paintings[index].paintingId),
            DataGridCell<String>(
                columnName: 'paintingset', value: paintings[index].paintingSet), DataGridCell<String>(
                columnName: 'franchiseOwner',
                value: paintings[index].franchiseOwner != null
                    ? paintings[index].franchiseOwner!.firstName! +
                    paintings[index].franchiseOwner!.lastName!
                    : 'N/A'),
            const DataGridCell<String>(columnName: 'barCode', value: 'QR'),
            DataGridCell<String>(
              columnName: 'paintingStatus',
              value: status[int.parse(paintings[index].status.toString())],
            ),
            DataGridCell<String>(
                columnName: 'status', value: paintings[index].damageStatus),
          ]);
    });
  }

  List<DataGridRow> _productData = [];

  @override
  List<DataGridRow> get rows => _productData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>((e) {
        if (e.columnName == 'barCode') {
          return Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8.0),
            child: const Icon(Icons.qr_code_2),
          );
        }
        return Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8.0),
          child: Text(e.value.toString()),
        );
      }).toList(),
    );
  }
}
