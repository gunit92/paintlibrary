import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/DeliveryCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/deliveryNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityDeliveryAllOrders extends HookConsumerWidget {
  ActivityDeliveryAllOrders({super.key});

  TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsyncValue = ref.watch(ordersStateProvider);

    useEffect(() {
      ref.read(ordersStateProvider.notifier).fetchDeliveryOrders(context,ref);
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : deliveryNavDrawer(index: 1),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: DeliveryCustomAppBar(1),
      ),
      body: _buildBody(context, ordersAsyncValue, ref),
    );
  }

  List<OrdersModel> filterOrder=[];

  Widget _buildBody(
      BuildContext context, OrdersState ordersState, WidgetRef ref) {

    void handleViewOrders(OrdersModel orders) {
      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => ActivityAdminProductDetails(
      //       product: product,
      //     ),
      //   ),
      // );

      context.pushNamed(AppRouteDelivery.deliveryOrdersDetails.name,extra: orders);
    }

    final isDate = useState<bool>(true);
    final isYearOnlySelected = useState<bool>(false);

// Helper function to match selected date logic
    bool _matchesSelectedDate(DateTime selectedDate, DateTime orderBookingDate) {
      print(isDate.value);
      print(isYearOnlySelected.value);
      // If the selectedDate has only the year, match the year
      if (isDate.value == false && isYearOnlySelected.value == true) {
        print("isYear");
        print(orderBookingDate.year == selectedDate.year);
        return orderBookingDate.year == selectedDate.year;
      }

      // If the selectedDate has the year and month, match the year and month
      if (isDate.value == false && isYearOnlySelected.value == false) {
        print("ismONTH");
        print(orderBookingDate.year == selectedDate.year &&
            orderBookingDate.month == selectedDate.month);
        return orderBookingDate.year == selectedDate.year &&
            orderBookingDate.month == selectedDate.month;
      }

      // If the selectedDate has the year, month, and day, match the full date
      return orderBookingDate.year == selectedDate.year &&
          orderBookingDate.month == selectedDate.month &&
          orderBookingDate.day == selectedDate.day;
    }

    // State for search query
    final searchQuery = useState("");
    final selectedDate = useState<DateTime?>(null);
    // Filter orders based on search query
    final filteredOrders = useMemoized(() {
      if (searchQuery.value.isEmpty && selectedDate.value == null) {
        // If there is no search query and no selected date, return all orders
        return ordersState.orderss ?? [];
      } else {
        return (ordersState.orderss ?? []).where((order) {
          final orderId = order.id?.toLowerCase() ?? "";
          final productName =
              order.products!.first.productId!.title?.toLowerCase() ?? "";
          final artist =
              order.products?.first.productId?.artist?.toLowerCase() ?? "";
          final orderName =
              order.products?.first.productId?.title?.toLowerCase() ?? "";
          final paintingId =
              order.products?.first.paintings?.first.paintingId?.paintingId!.toLowerCase() ?? "";
          final customerName =
          "${order.userId?.firstName} ${order.userId?.lastName}"
              .toLowerCase();
          final location = order.userId?.address?.toLowerCase() ?? "";
          final orderStatus = order.status?.toString().toLowerCase() ?? "";
          final query = searchQuery.value.toLowerCase();

          // Check if the order fields contain the search query
          final matchesSearch = orderName.contains(query) ||
              orderId.contains(query) ||
              productName.contains(query) ||
              customerName.contains(query) ||
              location.contains(query) ||
              artist.contains(query) ||
              paintingId.contains(query)||
              orderStatus.contains(query);

          // Get the booking end date (ensure it's not null)
          final bookingEndDate = order.products?.first.bookingEndDate;
          print("----------------->"+bookingEndDate.toString());

          if (bookingEndDate == null) {
            // Skip orders that don't have a bookingEndDate
            return false;
          }

          // Create a DateTime for bookingEndDate, without the time component
          final orderBookingDate = DateTime(
            bookingEndDate.year,
            bookingEndDate.month,
            bookingEndDate.day,
          );

          print("in search");
          print(selectedDate.value);
          // Date filtering based on the selectedDate:
          final matchesDate = selectedDate.value != null
              ? _matchesSelectedDate(selectedDate.value!, orderBookingDate)
              : true; // If no date selected, consider all orders as matching the date

          // Return true if both search and date match
          return matchesSearch && matchesDate;
        }).toList();
      }
    }, [searchQuery.value, selectedDate.value]);

    print(filteredOrders);

    filterOrder=searchQuery.value.isEmpty && selectedDate.value == null
        ? ordersState.orderss ?? []
        : filteredOrders;


    final ordersDataSource = OrdersDataSource(
        ordersData: filterOrder,
        onViewOrders: handleViewOrders,
        ref: ref,
        context: context);

    return ResponsiveRowColumn(
      layout: ResponsiveRowColumnType.ROW,
      children: [
        if (ResponsiveBreakpoints.of(context).isDesktop)
          ResponsiveRowColumnItem(
            child: deliveryNavDrawer(index: 1),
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
                              "All Orders",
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
                                controller: _searchController,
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
                                onChanged: (val) {
                                  searchQuery.value = val;
                                },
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
                            child: ordersState.orderss == null || ordersState.orderss!.isEmpty ? Center(child: Text("Data Not Found")) : SfDataGrid(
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
                                  columnName: 'paintingCode',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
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
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Product Image',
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
                                      'View',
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
                                  columnName: 'pickupAddress',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Pickup Address',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'deliveryAddress',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Delivery Address',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'location',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Location',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'deliveryMonth',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Delivery Month',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'orderStatus',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Order Status',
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
          DataGridCell<String>(columnName: 'orderedProductName', value:e.products!.first.productId == null ? "N/A":e.products!.first.productId!.title),
          DataGridCell<String>(columnName: 'paintingCode', value:e.products!.first.paintings!.first.paintingId == null ? "N/A" : e.products!.first.paintings!.first.paintingId!.paintingId.toString()),
          DataGridCell<List<String>>(columnName: 'productImage', value:e.products!.first.productId == null ? [] :e.products!.first.productId!.images),
          DataGridCell<OrdersModel>(columnName: 'view', value: e),
          if(e.userId?.firstName != null)
          DataGridCell<String>(columnName: 'customerName', value: e.userId!.firstName! + " " + e.userId!.lastName!),
          DataGridCell<String>(columnName: 'pickupAddress', value: e.pickupLocation),
          DataGridCell<String>(columnName: 'deliveryAddress', value: e.userId!.address),
          DataGridCell<String>(columnName: 'location', value: "${e.userId!.location!.area} - (${e.userId!.location!.pinCode})" ),
          DataGridCell<List<String>>(columnName: 'deliveryMonth', value: e.products!.first.rentalMonths),
          DataGridCell<String>(columnName: 'orderStatus', value: e.status.toString()),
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
          }else if(e.columnName == 'deliveryMonth'){
            final List<String>? months = e.value;
            print(e.value);
            return Container(
                padding: const EdgeInsets.all(8.0),
                alignment: Alignment.center,
                child: (months == null || months.isEmpty)
                    ? const Text('N/A')
                    : SizedBox(
                  height: 100,
                  child: Wrap(
                    children: months.map((m) => Padding(
                    padding: const EdgeInsets.symmetric(
                    horizontal: 2.0, vertical: 5),
                    child: Text(
                      // index % 2 == 0 ? months[index]+",\n" : months[index]+",",
                      m+",",
                      textAlign: TextAlign.center,
                    ),
                  )
                    ).toList(),
                  )
                ));
          }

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
