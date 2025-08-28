import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityAdminReturnedOrders extends HookConsumerWidget {
  const ActivityAdminReturnedOrders({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsyncValue = ref.watch(ordersStateProvider);

    useEffect(() {
      ref.read(ordersStateProvider.notifier).fetchReturnedOrders(context);
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 9),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(9),
      ),
      body: _buildBody(context, ordersAsyncValue, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, OrdersState ordersState, WidgetRef ref) {
    void handleViewOrders(OrdersModel orders) {
      context.pushNamed(AppRouteAdmin.returnedOrdersDetails.name, extra: orders);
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
            child: adminNavDrawer(index: 9),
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
                            const SizedBox(height: 50),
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
                                  prefixIcon: const Icon(Icons.search),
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
                            child: Stack(
                              children: [
                                SfDataGrid(
                                  gridLinesVisibility: GridLinesVisibility.none,
                                  headerGridLinesVisibility:
                                  GridLinesVisibility.none,
                                  rowHeight: 100,
                                  headerRowHeight: 70,
                                  columnWidthMode: ColumnWidthMode.none,
                                  highlightRowOnHover: true,
                                  source: ordersDataSource,
                                  columns: <GridColumn>[
                                    GridColumn(
                                      columnName: 'orderId',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Order ID',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'paintingCode',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Painting Code',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'orderedProductName',
                                      width: 190,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Ordered Product Name',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'customerName',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Customer Name',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),

                                    GridColumn(
                                      columnName: 'deliveryLocation',
                                      width: 150,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Delivery Location',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'productDeliveredDate',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Delivered Date',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'productReturnedDate',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Returned Date',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'view',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'View Details',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Positioned.fill(
                                  top: 70, // Position below the table header
                                  child: Center(
                                    child: ordersState.error != null
                                        ? Text(
                                      "Error: ${ordersState.error}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    )
                                        : (ordersState.orderss == null ||
                                        ordersState.orderss!.isEmpty)
                                        ? Text(
                                      "No orders found",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey.shade600,
                                      ),
                                    )
                                        : const SizedBox.shrink(),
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
          DataGridCell<String>(
              columnName: 'paintingCode',
              value: e.products!.first.paintings!.first.paintingId == null
                  ? "N/A"
                  : e.products!.first.paintings!.first.paintingId!.paintingId
                  .toString()),
          DataGridCell<String>(
              columnName: 'orderedProductName',
              value: e.products!.first.productId == null
                  ? "N/A"
                  : e.products!.first.productId!.title),
          DataGridCell<String>(
              columnName: 'customerName',
              value: e.userId!.firstName! + " " + e.userId!.lastName!),
          DataGridCell<String>(
              columnName: 'deliveryLocation', value: e.userId!.address),
          DataGridCell<String>(
              columnName: 'productDeliveredDate',
              value: DateTime.parse(e.products!.first.bookingDate.toString())
                  .toIso8601String()
                  .split('T')[0]),
          DataGridCell<String>(
              columnName: 'productReturnedDate',
              value: e.products?.first.bookingEndDate != null
                  ? DateTime.parse(
                  e.products!.first.bookingEndDate.toString())
                  .toIso8601String()
                  .split('T')[0]
                  : 'N/A'),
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
            return Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: (images == null || images.isEmpty)
                  ? const Text(
                'N/A',
                overflow: TextOverflow.ellipsis,
              )
                  : SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 2.0, vertical: 5),
                      child: Container(
                        decoration: BoxDecoration(
                          border:
                          Border.all(color: Colors.black, width: 2.0),
                        ),
                        child: Image.network(
                          ApiConfig.imageUrl + images[index],
                          height: 80,
                          width: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.broken_image,
                              size: 50,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          } else if (e.columnName == 'update') {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                margin:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                height: 10,
                width: 20,
                child: IconButton(
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onPressed: () {
                    context.goNamed(AppRouteAdmin.updateProducts.name,
                        extra: e.value);
                  },
                  icon: const Icon(Icons.edit),
                ),
              ),
            );
          } else if (e.columnName == 'view') {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              height: 10,
              width: 50,
              child: TextButton(
                onPressed: () => onViewOrders(e.value),
                child: const Text(
                  "View",
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          } else if (e.columnName == 'status') {
            final orders = e.value as OrdersModel;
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
                  onTap: () async {},
                  child: Center(
                    child: Text(
                      orders.status == true ? "Active" : "Inactive",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ),
            );
          } else {
            return Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(8.0),
              child: Text(
                e.value.toString(),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            );
          }
        }).toList());
  }
}