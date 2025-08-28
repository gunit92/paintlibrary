import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityFranchiseReturnedOrders extends HookConsumerWidget {
  const ActivityFranchiseReturnedOrders({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsyncValue = ref.watch(ordersStateProvider);

    useEffect(() {
      ref.read(ordersStateProvider.notifier).fetchFranchiseReturnedOrders(context,ref);
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : franchiseNavDrawer(index: 7),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: OtherCustomAppBar(7),
      ),
      body: _buildBody(context, ordersAsyncValue, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, OrdersState ordersState, WidgetRef ref) {
    // if (ordersState.isLoading) {
    //   return const Center(child: CircularProgressIndicator());
    // }
    //
    // if (ordersState.error != null) {
    //   return Center(child: Text("Error: ${ordersState.error}"));
    // }
    //
    // if (ordersState.orderss == null || ordersState.orderss!.isEmpty) {
    //   return const Center(child: Text("No Products Available"));
    // }

    void handleViewOrders(OrdersModel orders) {
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => ActivityAdminProductDetails(
      //       product: product,
      //     ),
      //   ),
      // );

      context.pushNamed(AppRouteFranchise.franchiseReturnedOrdersDetails.name,extra: orders);
    }

    final ordersDataSource = OrdersDataSource(
        ordersData: ordersState.orderss ?? [],
        onViewOrders: handleViewOrders,
        ref: ref,
        context: context);

    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: franchiseNavDrawer(index: 7),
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
                              "Received Orders",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 50,),
                            // const Spacer(),
                            // ElevatedButton(
                            //   onPressed: () {
                            //     context.goNamed(AppRouteAdmin.addProducts.name);
                            //   },
                            //   child: const Text("Add Product"),
                            // ),
                            // const SizedBox(width: 16),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(width: 16),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.25,
                              height: 40,
                              child: TextField(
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
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.70,
                            child: ordersState.orderss == null || ordersState.orderss!.isEmpty ? Center(child: Text("Data Not Found")) :SfDataGrid(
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
                              source: ordersDataSource,
                              columns: <GridColumn>[
                                GridColumn(
                                  columnName: 'orderId',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Order ID',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'paintingCode',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 25,right: 20),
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
                                  columnName: 'orderedProductName',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Ordered Product Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'customerName',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Customer Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'deliveryLocation',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Delivery Location',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'productDeliveredDate',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Delivery Date',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'productReturnedDate',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Returned Date',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'view',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'View Details',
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
}

class OrdersDataSource extends DataGridSource {
  final void Function(OrdersModel orders) onViewOrders;

  final WidgetRef ref;
  final BuildContext context;
  OrdersDataSource({
    required List<OrdersModel> ordersData,
    required this.onViewOrders,
    required this.ref,
    required this.context,
  }) {
    _ordersData = ordersData
        .map<DataGridRow>(
          (e) => DataGridRow(
        cells: [
          DataGridCell<String>(columnName: 'orderId', value: e.id),
          DataGridCell<String>(columnName: 'paintingCode', value:e.products!.first.paintings!.first.paintingId == null ? "N/A" : e.products!.first.paintings!.first.paintingId!.paintingId.toString()),
          DataGridCell<String>(columnName: 'orderedProductName', value:e.products!.first.productId == null ? "N/A":e.products!.first.productId!.title),
          DataGridCell<String>(columnName: 'customerName', value: e.userId!.firstName! + " " + e.userId!.lastName!),
          DataGridCell<String>(columnName: 'location', value: e.userId!.address),
          DataGridCell<String>(columnName: 'productDeliveredDate', value: DateTime.parse(e.products!.first.bookingDate.toString()).toIso8601String().split('T')[0]),
          DataGridCell<String>(columnName: 'productReturnedDate', value: e.products?.first.bookingEndDate != null ? DateTime.parse(e.products!.first.bookingEndDate.toString()).toIso8601String().split('T')[0] : 'N/A',),
          DataGridCell<OrdersModel>(columnName: 'view', value: e),
        ],
      ),
    )
        .toList();
  }
  List<DataGridRow> _ordersData = [];

  @override
  List<DataGridRow> get rows => _ordersData;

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
                              width: 40,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.broken_image,
                                    size:
                                    50); // Fallback for broken image
                              },
                            ),
                          ),
                        );
                      }),
                ));
          } else if (e.columnName == 'update') {
            return Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 16),
                    height: 10,
                    width: 20,
                    child: IconButton(
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onPressed: () {
                          context.goNamed(AppRouteAdmin.updateProducts.name,
                              extra: e.value);
                        },
                        icon: const Icon(Icons.edit))));
          } else if (e.columnName == 'view') {
            return Container(
              margin:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              height: 10,
              width: 50,
              child: TextButton(
                onPressed: () => onViewOrders(e.value),
                child: const Text("View"),
              ),
            );
          } else if (e.columnName == 'status') {
            final orders = e.value as OrdersModel;
            // bool status = product.status;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 10,
                width: 50,
                margin:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: orders.status == true
                          ? KConstantColors.greenColor
                          : KConstantColors.darkRedColor),
                ),
                child: InkWell(
                  onTap: () async {
                    // product.status = product.status == true ? false : true;
                    // await ref.read(ordersStateProvider.notifier).toggleOrders(
                    //     context, product.id!, product.status!, ref);
                  },
                  child: Center(
                    child: Text(orders.status == true ? "Active" : "Inactive"),
                  ),
                ),
              ),
            );
          }
          // Code for delivery months
          // else if(e.columnName == 'deliveryMonth'){
          //   final List<String>? months = e.value;
          //   print(e.value);
          //   return Container(
          //       padding: const EdgeInsets.all(8.0),
          //       alignment: Alignment.center,
          //       child: (months == null || months.isEmpty)
          //           ? const Text('N/A')
          //           : SizedBox(
          //         height: 100,
          //         child: Wrap(
          //           children: months.map((m) => Padding(
          //           padding: const EdgeInsets.symmetric(
          //           horizontal: 2.0, vertical: 5),
          //           child: Text(
          //             // index % 2 == 0 ? months[index]+",\n" : months[index]+",",
          //             m+",",
          //             textAlign: TextAlign.center,
          //           ),
          //         )
          //           ).toList(),
          //         )
          //       ));
          // }

          else {
            return Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8.0),
              child: Text(e.value.toString(),textAlign: TextAlign.center,),
            );
          }
        }).toList());
  }
}
