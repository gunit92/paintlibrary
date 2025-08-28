import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/provider/painting_provider.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:universal_html/html.dart' as html;  // For web download

class ActivityAdminProductDetails extends HookConsumerWidget {
  final ProductsModel product;

  const ActivityAdminProductDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(paintingStateProvider.notifier).fetchPaintings(context, product.id.toString());
      return null;
    }, []);
    // @override
    // Widget build(BuildContext context, WidgetRef ref) {
    //   useEffect(() {
    //     ref.read(productStateProvider.notifier).fetchProducts(context);
    //   });
    // }

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 7),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(7),
      ),
      body: _buildBody(context, product, ref),
    );
  }

  Widget _buildBody(BuildContext context, ProductsModel product, WidgetRef ref) {
    final paintingsAsysnc = ref.watch(paintingStateProvider);

    final formattedDate = DateFormat('yyyy-dd-MM').format(product.purchaseDate!);
    final List<Widget> textInfoWidgets = [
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
          SizedBox(
              width: 110, child: Text("${product.category['category_name']}")),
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
          SizedBox(width: 110, child: Text(product.paintingType!)),
        ],
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: NeverScrollableScrollPhysics(),
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 110 : 110,
              child: Text(
                "Supplier name",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text(product.supplier!)),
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
          SizedBox(width: 110, child: Text(product.size!)),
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
          SizedBox(width: 110, child: Text(product.frameType!)),
        ],
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: NeverScrollableScrollPhysics(),
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 110 : 110,
              child: Text(
                "Original cost",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text(product.originalPrice.toString())),
          ],
        ),
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Country",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text(product.sourceCountry!)),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Source code",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text(product.sourceCode!)),
        ],
      ),
      SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 110 : 110,
              child: Text(
                "Purchase price",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text(product.discount.toString())),
          ],
        ),
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Canva type",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text(product.canvaType!)),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Artist name",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text(product.artist!)),
        ],
      ),
      SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            SizedBox(
              width: ResponsiveBreakpoints.of(context).isDesktop ? 110 : 110,
              child: Text(
                "Total cost",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
                width: 10,
                child: Text(
                  ":",
                  style: TextStyle(fontWeight: FontWeight.bold),
                )),
            SizedBox(width: 110, child: Text(product.totalPrice.toString())),
          ],
        ),
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Procruement date",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
              width: 10,
              child: Text(
                ":",
                style: TextStyle(fontWeight: FontWeight.bold),
              )),
          SizedBox(width: 110, child: Text(formattedDate)),
        ],
      ),
      Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              "Remark",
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
            child: Text(product.remark!),
          ),
        ],
      )
    ];

    final productDataSource =
        ProductDetailsDataSource(paintings: paintingsAsysnc.paintings ?? []);
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: adminNavDrawer(index: 7),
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
                                "Product Detail",
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: IconButton(
                                  onPressed: () {
                                    showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            actions: [
                                              TextButton(
                                                style:  ButtonStyle(
                                                    foregroundColor:
                                                        WidgetStatePropertyAll(
                                                            KConstantColors
                                                                .blackColor)),
                                                onPressed: () {
                                                  context.pop();
                                                },
                                                child: const Text("No"),
                                              ),
                                              ElevatedButton(
                                                style: const ButtonStyle(
                                                    backgroundColor:
                                                        WidgetStatePropertyAll(
                                                            KConstantColors
                                                                .darkRedColor)),
                                                onPressed: () {
                                                  ref
                                                      .read(productStateProvider
                                                          .notifier)
                                                      .deleteProduct(
                                                          product.id!, context);
                                                  Navigator.of(context).pop();
                                                  Navigator.of(context).pop();
                                                  // context.pushNamed(AppRouteAdmin.productList.name);
                                                  // Navigator.popUntil(
                                                  //     context,
                                                  //     ModalRoute.withName(
                                                  //         AppRouteAdmin
                                                  //             .adminDashboard
                                                  //             .name));
                                                },
                                                child: const Text("Yes"),
                                              ),
                                            ],
                                            content: const Text(
                                              "Are you sure you want to delete this product?",
                                            ),
                                          );
                                        });
                                  },
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                ),
                              )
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
                                              layout: ResponsiveBreakpoints.of(context).isDesktop? ResponsiveRowColumnType.ROW: ResponsiveRowColumnType.COLUMN,
                                              children: [
                                                ResponsiveRowColumnItem(
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.black12,
                                                      border: Border.all(
                                                          width: 4,
                                                          color: Colors.black54
                                                      ),
                                                    ),
                                                    width: ResponsiveBreakpoints.of(context).isDesktop
                                                        ? MediaQuery.of(context).size.width * 0.18
                                                        : 300,
                                                    height: ResponsiveBreakpoints.of(context).isDesktop
                                                        ? 200
                                                        : 210,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 12, right: 12),
                                                      child: Center(
                                                        child: CarouselSlider(
                                                          options: CarouselOptions(
                                                              height: ResponsiveBreakpoints.of(context).isDesktop
                                                                  ? 195 // Height for desktop
                                                                  : 300, // Height for mobile
                                                              viewportFraction: 1.0
                                                          ),
                                                          items: product.images!
                                                              .map((item) => Center(
                                                                    child: Image.network(
                                                                      ApiConfig.imageUrl + item,
                                                                      fit: BoxFit.cover,
                                                                      width: 250,
                                                                    ),
                                                                  ))
                                                              .toList(),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                ResponsiveRowColumnItem(
                                                  child: SizedBox(
                                                    width: 8,
                                                    height : ResponsiveBreakpoints.of(context).isDesktop ? 0 : 10,
                                                  ),
                                                ),
                                                ResponsiveRowColumnItem(
                                                  child: Container(
                                                    width: ResponsiveBreakpoints.of(context).isDesktop
                                                        ? MediaQuery.of(context).size.width * 0.59
                                                        : MediaQuery.of(context).size.width * 0.9,
                                                    height: ResponsiveBreakpoints.of(context).isDesktop
                                                        ? 200
                                                        : 250,
                                                    decoration: BoxDecoration(
                                                        gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topCenter,
                                                          end:
                                                              Alignment.bottomRight,
                                                          colors: [
                                                            Colors.grey.shade50,
                                                            Colors.blueGrey.shade50,
                                                            Colors.grey.shade50,
                                                          ],
                                                        ),
                                                        border: Border.all(
                                                            color: Colors.black,
                                                            width: 2.0)),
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
                                                                  product.title!,
                                                                  style:
                                                                      const TextStyle(fontSize: 22, fontWeight: FontWeight.bold,),
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                width: 30,
                                                              ),
                                                              Text(
                                                                "Product ID : ${product.productId}",
                                                                style: TextStyle(fontWeight: FontWeight.w700),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        const Divider(
                                                          color: Colors.blueGrey,
                                                        ),
                                                        const SizedBox(
                                                          height: 8,
                                                        ),
                                                        SingleChildScrollView(
                                                          scrollDirection:ResponsiveBreakpoints.of(context).isDesktop ? Axis.vertical : Axis.horizontal,
                                                          child: Padding(
                                                            padding: const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 8),
                                                            child: SizedBox(
                                                              // color: Colors.amber,
                                                              height: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .height * 0.18,
                                                              width: ResponsiveBreakpoints.of(context).isDesktop
                                                                  ? double.maxFinite // Fixed width for desktop
                                                                  : MediaQuery.of(context).size.width * 1.3,
                                                              child: GridView.builder(
                                                                  shrinkWrap: true,
                                                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                                                      mainAxisExtent: 18,
                                                                      crossAxisCount:ResponsiveBreakpoints.of(context).isDesktop? 3 : 2,
                                                                      mainAxisSpacing: 1,
                                                                      crossAxisSpacing: 1,
                                                                      childAspectRatio: 1.5
                                                                  ),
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
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            SingleChildScrollView(
                                              scrollDirection: ResponsiveBreakpoints.of(context).isDesktop? Axis.vertical: Axis.horizontal,
                                              child: Container(
                                                width: MediaQuery.of(context).size.width * 0.9,
                                                child: SfDataGrid(
                                                    gridLinesVisibility:
                                                        GridLinesVisibility.vertical, headerGridLinesVisibility:
                                                            GridLinesVisibility.both,
                                                    rowHeight: 70,
                                                    headerRowHeight: 60,
                                                    defaultColumnWidth:
                                                        ResponsiveBreakpoints.of(context).isDesktop
                                                            ? MediaQuery.of(context).size.width * 0.1295
                                                            : MediaQuery.of(context).size.width * 0.3,
                                                    highlightRowOnHover: true,
                                                    source: productDataSource,
                                                    columns: [
                                                      GridColumn(
                                                        columnName: 'paintingCode',
                                                        label: const Center(
                                                          child: Text(
                                                            "Painting Code",
                                                            style: TextStyle(fontWeight: FontWeight.bold),
                                                          ),
                                                        ),
                                                      ),
                                                      GridColumn(
                                                        columnName: 'paintingset',
                                                        label: const Center(
                                                          child: Text(
                                                            "Painting Set",
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                      ),
                                                      GridColumn(
                                                        columnName:
                                                            'franchiseOwner',
                                                        label: const Center(
                                                          child: Text(
                                                            "Franchise Owner",
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                      ),
                                                      GridColumn(
                                                        columnName: 'barCode',
                                                        label: const Center(
                                                            child: Text(
                                                          "QR Code",
                                                          style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight.bold),
                                                        )),
                                                      ),
                                                      GridColumn(
                                                        columnName: 'status',
                                                        label: const Center(
                                                            child: Text(
                                                          "Status",
                                                          style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight.bold),
                                                        )),
                                                      ),
                                                      GridColumn(
                                                        columnName: 'damageStatus',
                                                        label: const Center(
                                                          child: Text(
                                                            "Damage Status",
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                      )
                                                    ]
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                ),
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
       'Not in Use','Active','Lost'
    ];
    _productData = List.generate(paintings.length, (index) {
      return DataGridRow(
          cells: [
        DataGridCell<String>(
            columnName: 'paintingcode', value: paintings[index].paintingId),
            DataGridCell<String>(
                columnName: 'paintingset', value: paintings[index].paintingSet),
            DataGridCell<String>(
              columnName: 'franchiseOwner',
              value: paintings[index].franchiseOwner != null
                  ? "${paintings[index].franchiseOwner!.firstName ?? 'N/A'} "
                  "${paintings[index].franchiseOwner!.lastName ?? 'N/A'}\n "
                  "${paintings[index].franchiseOwner!.location?.area ?? 'N/A'} - "
                  "(${paintings[index].franchiseOwner!.location?.pinCode ?? 'N/A'})"
                  : 'N/A',
            ),
            DataGridCell<String>(columnName: 'barCode', value: paintings[index].qrCode),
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
          return Row(
            children: [
              Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(8.0),
                child: e.value!=null?Image.network(ApiConfig.qrCodeUrl+e.value):Text("N/A"),
              ),
              IconButton.filled(
                  onPressed: () async {
                   downloadImage(ApiConfig.qrCodeUrl+e.value , DateTime.now().millisecond.toString());
                  },
                  icon: Icon(Icons.download))
            ],
          );
        }
        return Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8.0),
          child: Text(e.value!=null?e.value.toString():"N/A"),
        );
      }).toList(),
    );
  }
  Future<void> downloadImage(String imageUrl, String fileName) async {
    try {
      Dio dio = Dio();

      // Fetch the image as a response (with responseType set to bytes)
      Response response = await dio.get(imageUrl, options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode == 200) {
        Uint8List imageBytes = response.data;

        if (kIsWeb) {
          // Web-specific logic: Create a Blob and trigger download
          _downloadImageWeb(imageUrl, fileName);
        } else {
          // Android/iOS-specific logic: Save to local storage
          _downloadAndSaveImageWithDio(imageUrl, fileName);
        }
      } else {
        // If the image can't be fetched, show an error
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text('Failed to download image')),
        // );
      }
    } catch (e) {
      print("Error downloading image: $e");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Error downloading image')),
      // );
    }
  }

  void _downloadImageWeb(String url, String fileName) {
    // Web-specific logic: Create a Blob and trigger download
    // final blob = html.Blob([imageBytes]);
    // final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..target = 'blank'
      ..download = fileName
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  // Future<void> _saveImageToLocal(Uint8List imageBytes, String fileName) async {
  //   // Request storage permission (Android)
  //   await Permission.storage.request();
  //
  //   if (!await Permission.storage.isGranted) {
  //     // If the user denied permission, show an error
  //     print("Storage permission is required");
  //     return;
  //   }
  //
  //   // Get the device's directory to save the file
  //   Directory? directory = await getExternalStorageDirectory();
  //   String filePath = "${directory?.path}/$fileName";
  //
  //   // Write the image file to the device
  //   File file = File(filePath);
  //   await file.writeAsBytes(imageBytes);
  //
  //   // Show success message
  //   print("Image saved at $filePath");
  //   // ScaffoldMessenger.of(context).showSnackBar(
  //   //   SnackBar(content: Text('Image downloaded successfully')),
  //   // );
  // }

  Future<void> _downloadAndSaveImageWithDio(String imageUrl, String fileName) async {
    // Request storage permission (Android and iOS)
    if (Platform.isAndroid) {
      await Permission.storage.request();
      if (!await Permission.storage.isGranted) {
        print("Storage permission is required");
        return;
      }
    }

    // Create Dio instance
    Dio dio = Dio();

    try {
      // Get the device's directory to save the file
      Directory? directory;
      if (Platform.isAndroid) {
        directory = await getExternalStorageDirectory();
      } else if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      }

      if (directory == null) {
        print("Failed to get directory path");
        return;
      }

      // Define the full file path
      String filePath = "${directory.path}/$fileName";

      // Download the image and save it directly to the local storage
      await dio.download(imageUrl, filePath);

      // Show success message
      print("Image saved at $filePath");
      // Optionally show a snack bar or some UI feedback
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Image downloaded successfully')),
      // );
    } catch (e) {
      print("Error downloading image: $e");
    }
  }
}