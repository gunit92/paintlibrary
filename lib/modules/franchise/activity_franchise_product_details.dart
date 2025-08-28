import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/provider/painting_provider.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityFranchiseProductDetails extends HookConsumerWidget {
  final ProductsModel product;

  const ActivityFranchiseProductDetails({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(paintingStateProvider.notifier).fetchFranchisePaintings(context,ref,product.id.toString());
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : franchiseNavDrawer(index: 3),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: OtherCustomAppBar(3),
      ),
      body: _buildBody(context, product, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, ProductsModel product, WidgetRef ref) {
    final paintingsAsync = ref.watch(paintingStateProvider);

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
              "Procurement date",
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
    ProductDetailsDataSource(paintings: paintingsAsync.paintings ?? []);
    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: franchiseNavDrawer(index: 3),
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
                                                                  childAspectRatio: 1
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
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 20.0),
                                              child: SfDataGrid(
                                                  gridLinesVisibility:
                                                  GridLinesVisibility.vertical, headerGridLinesVisibility:
                                              GridLinesVisibility.both,
                                                  rowHeight: 70,
                                                  headerRowHeight: 60,
                                                  defaultColumnWidth:
                                                  ResponsiveBreakpoints.of(context).isDesktop
                                                      ? MediaQuery.of(context).size.width * 0.15
                                                      : MediaQuery.of(context).size.width * 0.3,
                                                  highlightRowOnHover: true,
                                                  source: productDataSource,
                                                  columns: [
                                                    GridColumn(
                                                      columnName: 'paintingset',
                                                      label: const Center(
                                                        child: Text(
                                                          "Painting Set",
                                                          style: TextStyle(fontWeight: FontWeight.bold),
                                                        ),
                                                      ),
                                                    ),
                                                    GridColumn(
                                                      columnName: 'paintingCode',
                                                      label: const Center(
                                                        child: Text(
                                                          "Painting Code",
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
                                                            "Bar Code",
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
                columnName: 'paintingset', value: paintings[index].paintingSet),
            DataGridCell<String>(
                columnName: 'paintingcode', value: paintings[index].paintingId),
            // DataGridCell<String>(
            //     columnName: 'franchiseOwner',
            //     value: paintings[index].franchiseOwner != null
            //         ? paintings[index].franchiseOwner!.firstName! +
            //         paintings[index].franchiseOwner!.lastName!
            //         : 'N/A'),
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
          return Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(8.0),
            child: e.value!=null?Image.network(ApiConfig.qrCodeUrl+e.value):Text("N/A"),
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
}
