import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:universal_html/html.dart' as html;
import 'package:excel/excel.dart' as excel;

class ActivityFranchiseTrendingReports extends HookConsumerWidget {
  const ActivityFranchiseTrendingReports({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsyncValue = ref.watch(productStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(productStateProvider.notifier).fetchFranchiseTrendingReports(context,ref);
      });
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : franchiseNavDrawer(index: 8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: OtherCustomAppBar(8),
      ),
      body: _buildBody(context, productAsyncValue, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, ProductState productState, WidgetRef ref) {
    if (productState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (productState.error != null) {
      return Center(child: Text("Error: ${productState.error}"));
    }

    if (productState.products == null || productState.products!.isEmpty) {
      return const Center(child: Text("No Products Available"));
    }

    final productDataSource = ProductDataSource(
        productData: productState.products!,
        ref: ref,
        context: context);

    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: franchiseNavDrawer(index: 8),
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
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(width: 16),
                            const Text(
                              "Trending Reports",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(right: 10.0),
                              child: InkWell(
                                onTap: (){
                                  exportFilteredListToExcel(context,productState.products ?? []);
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      "Export to Excel",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Icon(Icons.download)
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.74,
                            child: SfDataGrid(
                              gridLinesVisibility: GridLinesVisibility.none,
                              headerGridLinesVisibility:
                                  GridLinesVisibility.none,
                              rowHeight: 100,
                              headerRowHeight: 70,
                              defaultColumnWidth:
                                  ResponsiveBreakpoints.of(context).isDesktop
                                      ? MediaQuery.of(context).size.width * 0.12
                                      : MediaQuery.of(context).size.width * 0.3,
                              highlightRowOnHover: true,
                              source: productDataSource,
                              columns: <GridColumn>[
                                GridColumn(
                                  columnName: 'paintingCode',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Painting Code',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'productImage',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30),
                                    alignment: Alignment.center,
                                    child: SizedBox(
                                      width: 70,
                                      child: const Text(
                                        'Product Image',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'paintingName',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 40),
                                    alignment: Alignment.center,
                                    child: SizedBox(
                                      width: 80,
                                      child: const Text(
                                        'Painting Name',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'paintingCategory',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    // padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Painting Category',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'artistName',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Artist Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'paintingType',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Painting Type',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'size',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Size',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'canvasType',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Canvas Type',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'frameType',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Frame Type',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'avgRating',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Average Rating',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'reviewCount',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Review Count',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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

  Future<void> exportFilteredListToExcel(BuildContext context, List<ProductsModel> filteredList) async {

    // Create a new Excel document
    var excels = excel.Excel.createExcel();
    excel.Sheet sheet = excels['Sheet1'];
    // Add headers to the first row (map properties from OrdersModel)
    sheet.appendRow([
      'Painting Code',
      'Painting Name',
      'Painting Category',
      'Artist Name',
      'Size',
      'Canvas Type',
      'Frame Type',
      'Average Rating',
      'Review Count',
    ]);
    // Add data rows based on filteredList
    for (var product in filteredList) {
      sheet.appendRow([
        product.productId ?? '',
        product.title ?? '',
        product.category ?? '',
        product.artist ?? '',
        product.paintingType ?? '',
        product.size ?? '',
        product.canvaType ?? '',
        product.averageRating ?? '',
        product.reviewCount ?? '',
      ]);
    }

    if (kIsWeb) {
      // Web-specific logic: Trigger download
      _downloadExcelWeb(excels.encode()!);
    }
    else
    if (Platform.isAndroid) {
      // Android-specific logic: Save to device storage
      await _saveToAndroid(excels.encode()!);
    }
    else {
      // For other platforms, handle accordingly (iOS, Desktop)
      print("Platform not supported for export.");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Export functionality is not available on this platform")),
      );
    }
  }

  void _downloadExcelWeb(List<int> excelBytes) {
    // Web-specific logic: Create a Blob and trigger download
    final blob = html.Blob([Uint8List.fromList(excelBytes)]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'FilteredList.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
    print("Excel file download initiated for web.");
  }

  Future<void> _saveToAndroid(List<int> excelBytes) async {
    // Request storage permission (for Android)
    await Permission.storage.request();

    if (!await Permission.storage.isGranted) {
      // If the user denied permission, show an error
      print("Storage permission is required");
      return;
    }

    // Get the device's directory to save the file
    Directory? directory = await getExternalStorageDirectory();
    String filePath = "${directory?.path}/FilteredList.xlsx";

    // Write the Excel file to the device
    File(filePath)
      ..createSync(recursive: true)
      ..writeAsBytesSync(excelBytes);

    // Show success message
    print("Excel file saved at $filePath");
  }

}

class ProductDataSource extends DataGridSource {

  final WidgetRef ref;
  final BuildContext context;
  ProductDataSource({
    required List<ProductsModel> productData,
    required this.ref,
    required this.context,
  }) {
    _productData = productData.map<DataGridRow>((e) => DataGridRow(
            cells: [
              DataGridCell<String>(columnName: 'paintingCode', value: e.productId),
              DataGridCell<List<String>>(columnName: 'productImage', value: e.images),
              DataGridCell<String>(columnName: 'paintingName', value: e.title),
              DataGridCell<dynamic>(columnName: 'paintingCategory', value: e.category),
              DataGridCell<String>(columnName: 'artistName', value: e.artist),
              DataGridCell<String>(columnName: 'paintingType', value: e.paintingType),
              DataGridCell<String>(columnName: 'size', value: e.size),
              DataGridCell<String>(columnName: 'canvasType', value: e.canvaType),
              DataGridCell<String>(columnName: 'frameType', value: e.frameType),
              DataGridCell<int>(columnName: 'avgRating', value: e.averageRating),
              DataGridCell<int>(columnName: 'reviewCount', value: e.reviewCount),
            ],
          ),
        )
        .toList();
  }
  List<DataGridRow> _productData = [];

  @override
  List<DataGridRow> get rows => _productData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    int rowIndex = effectiveRows.indexOf(row);
    return DataGridRowAdapter(
        color: rowIndex % 2 == 0 ? Colors.white10 : Colors.blueGrey.shade50,
        cells: row.getCells().map<Widget>((e) {
          if (e.columnName == 'productImage') {
            final List<String>? images = e.value;
            print(e.value);
            return Container(
                padding: const EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: (images == null || images.isEmpty)
                    ? const Text('N/A')
                    : SizedBox(
                        height: 100,
                        child: ListView.builder(
                            itemCount: images.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 2.0, vertical: 5),
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: Colors.black, width: 2.0),
                                  ),
                                  child: Image.network(
                                    ApiConfig.imageUrl + images[index],
                                    height: 100,
                                    width: 30,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(Icons.broken_image,
                                          size: 50
                                      ); // Fallback for broken image
                                    },
                                  ),
                                ),
                              );
                            }),
                      ));
          } else {
            return Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8.0),
              child: Text(e.value.toString(),textAlign: TextAlign.center,),
            );
          }
        }).toList());
  }
}
