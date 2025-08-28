import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:excel/excel.dart' as excel;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/MonthyearPicker.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:universal_html/html.dart' as html;

class ActivityAdminAllOrders extends HookConsumerWidget {
  ActivityAdminAllOrders({super.key});

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsyncValue = ref.watch(ordersStateProvider);

    useEffect(() {
      ref.read(ordersStateProvider.notifier).fetchOrders(context);
      return null;
    }, []);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(8),
      ),
      body: _buildBody(context, ordersAsyncValue, ref),
    );
  }

  List<OrdersModel> filterOrder = [];

  Widget _buildBody(
      BuildContext context, OrdersState ordersState, WidgetRef ref) {
    void handleViewOrders(OrdersModel orders) {
      context.pushNamed(AppRouteAdmin.ordersDetails.name, extra: orders);
    }

    final isDate = useState<bool>(true);
    final isYearOnlySelected = useState<bool>(false);

    bool _matchesSelectedDate(DateTime selectedDate, DateTime orderBookingDate) {
      if (isDate.value == false && isYearOnlySelected.value == true) {
        return orderBookingDate.year == selectedDate.year;
      }
      if (isDate.value == false && isYearOnlySelected.value == false) {
        return orderBookingDate.year == selectedDate.year &&
            orderBookingDate.month == selectedDate.month;
      }
      return orderBookingDate.year == selectedDate.year &&
          orderBookingDate.month == selectedDate.month &&
          orderBookingDate.day == selectedDate.day;
    }

    final searchQuery = useState("");
    final selectedDate = useState<DateTime?>(null);

    final filteredOrders = useMemoized(() {
      if (searchQuery.value.isEmpty && selectedDate.value == null) {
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
          final paintingId = order.products?.first.paintings?.first.paintingId
              ?.paintingId!
              .toLowerCase() ??
              "";
          final customerName =
          "${order.userId?.firstName} ${order.userId?.lastName}"
              .toLowerCase();
          final location = order.userId?.address?.toLowerCase() ?? "";
          final orderStatus = order.status?.toString().toLowerCase() ?? "";
          final query = searchQuery.value.toLowerCase();
          final supplier =
              order.products!.first.productId?.supplier?.toLowerCase() ?? "";

          final matchesSearch = orderName.contains(query) ||
              orderId.contains(query) ||
              productName.contains(query) ||
              customerName.contains(query) ||
              location.contains(query) ||
              artist.contains(query) ||
              paintingId.contains(query) ||
              supplier.contains(query) ||
              orderStatus.contains(query);

          final bookingEndDate = order.products?.first.bookingDate;
          if (bookingEndDate == null) {
            return false;
          }

          final orderBookingDate = DateTime(
            bookingEndDate.year,
            bookingEndDate.month,
            bookingEndDate.day,
          );
          final deliveryDate = order.products?.first.bookingEndDate;
          final deliveryBookDate = DateTime(
            deliveryDate!.year,
            deliveryDate.month,
            deliveryDate.day,
          );

          bool isWithinRange = selectedDate.value != null
              ? selectedDate.value!.isAfter(orderBookingDate) &&
              selectedDate.value!.isBefore(deliveryBookDate)
              : false;

          final matchesDate = selectedDate.value != null
              ? _matchesSelectedDate(selectedDate.value!, orderBookingDate)
              : true;

          return (matchesSearch && matchesDate) || isWithinRange;
        }).toList();
      }
    }, [searchQuery.value, selectedDate.value]);

    filterOrder = searchQuery.value.isEmpty && selectedDate.value == null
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
            child: adminNavDrawer(index: 8),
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
                            const SizedBox(height: 50),
                            const Spacer(),
                            ResponsiveBreakpoints.of(context).isDesktop
                                ? const SizedBox()
                                : InkWell(
                              onTap: () {
                                exportFilteredListToExcel(
                                    context, filterOrder);
                              },
                              child: const Row(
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
                                  prefixIcon: const Icon(Icons.search),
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
                            const SizedBox(width: 16),
                            SizedBox(
                              height: ResponsiveBreakpoints.of(context).isDesktop
                                  ? 40
                                  : 55,
                              width: ResponsiveBreakpoints.of(context).isDesktop
                                  ? 240
                                  : 225,
                              child: ElevatedButton(
                                onPressed: () async {
                                  final action =
                                  await _showDateOrMonthYearPickerDialog(
                                      context);
                                  if (action != null) {
                                    if (action == 'fullDate') {
                                      final selected = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2101),
                                      );
                                      if (selected != null) {
                                        isDate.value = true;
                                        selectedDate.value = selected;
                                        isYearOnlySelected.value = false;
                                      } else {
                                        selectedDate.value = null;
                                      }
                                    } else if (action == 'monthYear') {
                                      final selected = await showMonthYearPicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2101),
                                      );
                                      if (selected != null) {
                                        isDate.value = false;
                                        isYearOnlySelected.value = false;
                                        selectedDate.value =
                                            DateTime(selected.year, selected.month);
                                      } else {
                                        selectedDate.value = null;
                                      }
                                    } else if (action == 'year') {
                                      final selected = await showYearPicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2101),
                                      );
                                      if (selected != null) {
                                        isDate.value = false;
                                        isYearOnlySelected.value = true;
                                        selectedDate.value = DateTime(selected.year);
                                      } else {
                                        selectedDate.value = null;
                                      }
                                    }
                                  }
                                },
                                child: Text(
                                  "Select Date, Month & Year  ( " +
                                      (selectedDate.value != null
                                          ? isDate.value == true
                                          ? selectedDate.value
                                          .toString()
                                          .split(" ")
                                          .first
                                          : isYearOnlySelected.value == true
                                          ? selectedDate.value!.year
                                          .toString()
                                          : "${selectedDate.value!.month.toString()} / ${selectedDate.value!.year.toString()}"
                                          : '') +
                                      " )",
                                  softWrap: true,
                                  overflow: TextOverflow.visible,
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                            const Spacer(),
                            ResponsiveBreakpoints.of(context).isDesktop
                                ? InkWell(
                              onTap: () {
                                exportFilteredListToExcel(
                                    context, filterOrder);
                              },
                              child: const Row(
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
                            )
                                : const SizedBox(),
                            const SizedBox(width: 20),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.68,
                            child: Stack(
                              children: [
                                SfDataGrid(
                                  gridLinesVisibility: GridLinesVisibility.none,
                                  headerGridLinesVisibility:
                                  GridLinesVisibility.none,
                                  rowHeight: 100,
                                  headerRowHeight: 70,
                                  columnWidthMode: ColumnWidthMode.none,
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
                                      columnName: 'orderedProductName',
                                      width: 150,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          ' Product Name',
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
                                      columnName: 'productImage',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Product Image',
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
                                      columnName: 'location',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Location',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'deliveryDate',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Delivery Date',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'orderStatus',
                                      width: 120,
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Order Status',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                  source: ordersDataSource,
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

  Future<void> exportFilteredListToExcel(
      BuildContext context, List<OrdersModel> filteredList) async {
    var excels = excel.Excel.createExcel();

    void addSimpleSheet(String sheetName, List<OrdersModel> allData) {
      excel.Sheet sheet = excels["Sheet1"];
      sheet.appendRow([
        'Order Id',
        'Product Name',
        'Product Id',
        'Painting Id',
        'Category',
        'Supplier',
        'Franchise Name',
        'Franchise Location',
        'Customer Name',
        'Pickup Location',
        'Assigned Delivery Boy',
        'Order Total',
        'Status',
        'Order Date',
        'Booking Start Date',
        'Booking End Date',
      ]);
      for (int i = 0; i < 16; i++) {
        sheet
            .cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: "#D3D3D3",
        );
        sheet.setColAutoFit(i);
      }

      for (var order in allData) {
        sheet.appendRow([
          order.id ?? '',
          order.products!.first.productId!.title ?? '',
          order.products!.first.productId!.productId ?? '',
          order.products!.first.paintings!.first.paintingId?.paintingId ?? '',
          order.products!.first.productId?.category['category_name'] ?? '',
          order.products!.first.productId!.supplier ?? '',
          "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.lastName}",
          "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.location!.area!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.location!.pinCode}",
          order.userId!.firstName! + " " + order.userId!.lastName!,
          order.pickupLocation ?? '',
          order.assignedDeliveryBoy?.firstName ?? '',
          order.orderTotal ?? 0,
          order.status ?? '',
          order.orderDate?.toIso8601String() ?? '',
          order.products!.first.bookingDate?.toIso8601String() ?? '',
          order.products!.first.bookingEndDate?.toIso8601String() ?? '',
        ]);
      }
    }

    void addGroupedSheet(
        String sheetName, List<OrdersModel> groupedData, String groupKeyFunction(OrdersModel)) {
      excel.Sheet sheet = excels[sheetName];
      sheet.appendRow([
        'Order Id',
        'Product Name',
        'Product Id',
        'Painting Id',
        'Category',
        'Supplier',
        'Franchise Name',
        'Franchise Location',
        'Customer Name',
        'Pickup Location',
        'Assigned Delivery Boy',
        'Order Total',
        'Status',
        'Order Date',
        'Booking Start Date',
        'Booking End Date',
      ]);
      for (int i = 0; i < 16; i++) {
        sheet
            .cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: "#D3D3D3",
        );
        sheet.setColAutoFit(i);
      }

      var grouped = <String, List<OrdersModel>>{};
      for (var order in groupedData) {
        var key = groupKeyFunction(order);
        if (!grouped.containsKey(key)) {
          grouped[key] = [];
        }
        grouped[key]!.add(order);
      }

      grouped.forEach((groupKey, orders) {
        sheet.appendRow([groupKey]);
        sheet
            .cell(excel.CellIndex.indexByColumnRow(
            columnIndex: 0, rowIndex: sheet.maxRows - 1))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 16,
          backgroundColorHex: "#FFFF00",
        );
        sheet.appendRow(['']);
        for (var order in orders) {
          sheet.appendRow([
            order.id ?? '',
            order.products!.first.productId!.title ?? '',
            order.products!.first.productId!.productId ?? '',
            order.products!.first.paintings!.first.paintingId?.paintingId ?? '',
            order.products!.first.productId?.category['category_name'] ?? '',
            order.products!.first.productId!.supplier ?? '',
            "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.lastName}",
            "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.location!.area!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.location!.pinCode}",
            order.userId!.firstName! + " " + order.userId!.lastName!,
            order.pickupLocation ?? '',
            order.assignedDeliveryBoy?.firstName ?? '',
            order.orderTotal ?? 0,
            order.status ?? '',
            order.orderDate?.toIso8601String() ?? '',
            order.products!.first.bookingDate?.toIso8601String() ?? '',
            order.products!.first.bookingEndDate?.toIso8601String() ?? '',
          ]);
        }
        sheet.appendRow(['']);
      });
    }

    void addGroupedSheetByFranchiseeAndSupplier(
        String sheetName, List<OrdersModel> groupedData) {
      excel.Sheet sheet = excels[sheetName];
      sheet.appendRow([
        'Order Id',
        'Product Name',
        'Product Id',
        'Painting Id',
        'Category',
        'Supplier',
        'Franchise Name',
        'Franchise Location',
        'Customer Name',
        'Pickup Location',
        'Assigned Delivery Boy',
        'Order Total',
        'Status',
        'Order Date',
        'Booking Start Date',
        'Booking End Date',
      ]);
      for (int i = 0; i < 16; i++) {
        sheet
            .cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: "#D3D3D3",
        );
        sheet.setColAutoFit(i);
      }

      var groupedByFranchisee = <String, List<OrdersModel>>{};
      for (var order in groupedData) {
        var franchisee =
            "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName.toString()} ${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.lastName}";
        if (!groupedByFranchisee.containsKey(franchisee)) {
          groupedByFranchisee[franchisee] = [];
        }
        groupedByFranchisee[franchisee]!.add(order);
      }

      groupedByFranchisee.forEach((franchiseeKey, franchiseeOrders) {
        sheet.appendRow([franchiseeKey]);
        sheet
            .cell(excel.CellIndex.indexByColumnRow(
            columnIndex: 0, rowIndex: sheet.maxRows - 1))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 16,
          backgroundColorHex: "#FFFF00",
        );
        sheet.appendRow(['']);

        var groupedBySupplier = <String, List<OrdersModel>>{};
        for (var order in franchiseeOrders) {
          var supplier =
              order.products?.first.productId?.supplier ?? 'Unknown Supplier';
          if (!groupedBySupplier.containsKey(supplier)) {
            groupedBySupplier[supplier] = [];
          }
          groupedBySupplier[supplier]!.add(order);
        }

        groupedBySupplier.forEach((supplierKey, supplierOrders) {
          sheet.appendRow([supplierKey]);
          sheet
              .cell(excel.CellIndex.indexByColumnRow(
              columnIndex: 0, rowIndex: sheet.maxRows - 1))
              .cellStyle = excel.CellStyle(
            bold: true,
            fontSize: 14,
            backgroundColorHex: "#ADD8E6",
          );
          sheet.appendRow(['']);

          for (var order in supplierOrders) {
            sheet.appendRow([
              order.id ?? '',
              order.products!.first.productId!.title ?? '',
              order.products!.first.productId!.productId ?? '',
              order.products!.first.paintings!.first.paintingId?.paintingId ?? '',
              order.products!.first.productId?.category['category_name'] ?? '',
              order.products!.first.productId!.supplier ?? '',
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.lastName}",
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.location!.area!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.location!.pinCode}",
              order.userId!.firstName! + " " + order.userId!.lastName!,
              order.pickupLocation ?? '',
              order.assignedDeliveryBoy?.firstName ?? '',
              order.orderTotal ?? 0,
              order.status ?? '',
              order.orderDate?.toIso8601String() ?? '',
              order.products!.first.bookingDate?.toIso8601String() ?? '',
              order.products!.first.bookingEndDate?.toIso8601String() ?? '',
            ]);
          }
          sheet.appendRow(['']);
        });
      });
    }

    void addGroupedSheetByFranchiseeAndCategory(
        String sheetName, List<OrdersModel> groupedData) {
      excel.Sheet sheet = excels[sheetName];
      sheet.appendRow([
        'Order Id',
        'Product Name',
        'Product Id',
        'Painting Id',
        'Category',
        'Supplier',
        'Franchise Name',
        'Franchise Location',
        'Customer Name',
        'Pickup Location',
        'Assigned Delivery Boy',
        'Order Total',
        'Status',
        'Order Date',
        'Booking Start Date',
        'Booking End Date',
      ]);
      for (int i = 0; i < 16; i++) {
        sheet
            .cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: "#D3D3D3",
        );
        sheet.setColAutoFit(i);
      }

      var groupedByFranchisee = <String, List<OrdersModel>>{};
      for (var order in groupedData) {
        var franchisee =
            "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName.toString()} ${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.lastName}";
        if (!groupedByFranchisee.containsKey(franchisee)) {
          groupedByFranchisee[franchisee] = [];
        }
        groupedByFranchisee[franchisee]!.add(order);
      }

      groupedByFranchisee.forEach((franchiseeKey, franchiseeOrders) {
        sheet.appendRow([franchiseeKey]);
        sheet
            .cell(excel.CellIndex.indexByColumnRow(
            columnIndex: 0, rowIndex: sheet.maxRows - 1))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 16,
          backgroundColorHex: "#FFFF00",
        );
        sheet.appendRow(['']);

        var groupedByCategory = <String, List<OrdersModel>>{};
        for (var order in franchiseeOrders) {
          var category = order.products?.first.productId?.category["category_name"] ??
              'Unknown category';
          if (!groupedByCategory.containsKey(category)) {
            groupedByCategory[category] = [];
          }
          groupedByCategory[category]!.add(order);
        }

        groupedByCategory.forEach((supplierKey, supplierOrders) {
          sheet.appendRow([supplierKey]);
          sheet
              .cell(excel.CellIndex.indexByColumnRow(
              columnIndex: 0, rowIndex: sheet.maxRows - 1))
              .cellStyle = excel.CellStyle(
            bold: true,
            fontSize: 14,
            backgroundColorHex: "#ADD8E6",
          );
          sheet.appendRow(['']);

          for (var order in supplierOrders) {
            sheet.appendRow([
              order.id ?? '',
              order.products!.first.productId!.title ?? '',
              order.products!.first.productId!.productId ?? '',
              order.products!.first.paintings!.first.paintingId?.paintingId ?? '',
              order.products!.first.productId?.category['category_name'] ?? '',
              order.products!.first.productId!.supplier ?? '',
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.lastName}",
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.location!.area!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.location!.pinCode}",
              order.userId!.firstName! + " " + order.userId!.lastName!,
              order.pickupLocation ?? '',
              order.assignedDeliveryBoy?.firstName ?? '',
              order.orderTotal ?? 0,
              order.status ?? '',
              order.orderDate?.toIso8601String() ?? '',
              order.products!.first.bookingDate?.toIso8601String() ?? '',
              order.products!.first.bookingEndDate?.toIso8601String() ?? '',
            ]);
          }
          sheet.appendRow(['']);
        });
      });
    }

    void addGroupedSheetByFranchiseeAndArtist(
        String sheetName, List<OrdersModel> groupedData) {
      excel.Sheet sheet = excels[sheetName];
      sheet.appendRow([
        'Order Id',
        'Product Name',
        'Product Id',
        'Painting Id',
        'Category',
        'Supplier',
        'Franchise Name',
        'Franchise Location',
        'Customer Name',
        'Pickup Location',
        'Assigned Delivery Boy',
        'Order Total',
        'Status',
        'Order Date',
        'Booking Start Date',
        'Booking End Date',
      ]);
      for (int i = 0; i < 16; i++) {
        sheet
            .cell(excel.CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 12,
          backgroundColorHex: "#D3D3D3",
        );
        sheet.setColAutoFit(i);
      }

      var groupedByFranchisee = <String, List<OrdersModel>>{};
      for (var order in groupedData) {
        var franchisee =
            "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName.toString()} ${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.lastName}";
        if (!groupedByFranchisee.containsKey(franchisee)) {
          groupedByFranchisee[franchisee] = [];
        }
        groupedByFranchisee[franchisee]!.add(order);
      }

      groupedByFranchisee.forEach((franchiseeKey, franchiseeOrders) {
        sheet.appendRow([franchiseeKey]);
        sheet
            .cell(excel.CellIndex.indexByColumnRow(
            columnIndex: 0, rowIndex: sheet.maxRows - 1))
            .cellStyle = excel.CellStyle(
          bold: true,
          fontSize: 16,
          backgroundColorHex: "#FFFF00",
        );
        sheet.appendRow(['']);

        var groupedByArtist = <String, List<OrdersModel>>{};
        for (var order in franchiseeOrders) {
          var category = order.products?.first.productId?.artist ?? 'Unknown Artist';
          if (!groupedByArtist.containsKey(category)) {
            groupedByArtist[category] = [];
          }
          groupedByArtist[category]!.add(order);
        }

        groupedByArtist.forEach((supplierKey, supplierOrders) {
          sheet.appendRow([supplierKey]);
          sheet
              .cell(excel.CellIndex.indexByColumnRow(
              columnIndex: 0, rowIndex: sheet.maxRows - 1))
              .cellStyle = excel.CellStyle(
            bold: true,
            fontSize: 14,
            backgroundColorHex: "#ADD8E6",
          );
          sheet.appendRow(['']);

          for (var order in supplierOrders) {
            sheet.appendRow([
              order.id ?? '',
              order.products!.first.productId!.title ?? '',
              order.products!.first.productId!.productId ?? '',
              order.products!.first.paintings!.first.paintingId?.paintingId ?? '',
              order.products!.first.productId?.category['category_name'] ?? '',
              order.products!.first.productId!.supplier ?? '',
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.lastName}",
              "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.location!.area!} ${order.products!.first.paintings!.first.paintingId?.franchiseOwner?.location!.pinCode}",
              order.userId!.firstName! + " " + order.userId!.lastName!,
              order.pickupLocation ?? '',
              order.assignedDeliveryBoy?.firstName ?? '',
              order.orderTotal ?? 0,
              order.status ?? '',
              order.orderDate?.toIso8601String() ?? '',
              order.products!.first.bookingDate?.toIso8601String() ?? '',
              order.products!.first.bookingEndDate?.toIso8601String() ?? '',
            ]);
          }
          sheet.appendRow(['']);
        });
      });
    }

    addSimpleSheet("Sheet1", filteredList);

    var artistWiseDataAllCompany = filteredList
        .where((order) => order.products?.first.productId?.artist != null)
        .toList();
    addGroupedSheet(
        'Artist Wise Paintings - All Company',
        artistWiseDataAllCompany,
            (order) => order.products?.first.productId?.artist ?? 'Unknown Artist');

    var artistWiseDataFranchisee = filteredList
        .where((order) =>
    order.products?.first.paintings?.first.paintingId?.franchiseOwner != null)
        .toList();
    addGroupedSheetByFranchiseeAndArtist(
      'Artist Wise Paintings - Franchisee',
      artistWiseDataFranchisee,
    );

    var supplierWiseDataAllCompany = filteredList
        .where((order) => order.products?.first.productId?.supplier != null)
        .toList();
    addGroupedSheet(
        'Supplier Wise Paintings - All Company',
        supplierWiseDataAllCompany,
            (order) => order.products?.first.productId?.supplier ?? 'Unknown Supplier');

    var supplierWiseDataFranchisee = filteredList
        .where((order) =>
    order.products?.first.paintings?.first.paintingId?.franchiseOwner != null)
        .toList();
    addGroupedSheetByFranchiseeAndSupplier(
      'Supplier Wise Paintings - Franchisee',
      supplierWiseDataFranchisee,
    );

    var categoryWiseDataAllCompany = filteredList
        .where((order) => order.products?.first.productId?.category != null)
        .toList();
    addGroupedSheet(
        'Category Wise Paintings - All Company',
        categoryWiseDataAllCompany,
            (order) =>
        order.products?.first.productId?.category["category_name"] ??
            'Unknown Category');

    var categoryWiseDataFranchisee = filteredList
        .where((order) =>
    order.products?.first.paintings?.first.paintingId?.franchiseOwner != null)
        .toList();
    addGroupedSheetByFranchiseeAndCategory(
      'Category Wise Paintings - Franchisee',
      categoryWiseDataFranchisee,
    );

    var totalPaintingsFranchisee = filteredList
        .where((order) =>
    order.products?.first.paintings?.first.paintingId?.franchiseOwner != null)
        .toList();
    addGroupedSheet(
        'Total Paintings - Franchisee',
        totalPaintingsFranchisee,
            (order) =>
        "${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.firstName.toString()} ${order.products?.first.paintings?.first.paintingId?.franchiseOwner?.lastName}");

    var customerWisePainting =
    filteredList.where((order) => order.userId != null).toList();
    addGroupedSheet(
        'Customer Wise',
        customerWisePainting,
            (order) => "${order.userId?.firstName.toString()} ${order.userId?.lastName}");

    if (kIsWeb) {
      _downloadExcelWeb(excels.encode()!);
    } else if (Platform.isAndroid) {
      await _saveToAndroid(excels.encode()!);
    } else {
      print("Platform not supported for export.");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Export functionality is not available on this platform")),
      );
    }
  }

  Future<void> _saveToAndroid(List<int> excelBytes) async {
    await Permission.storage.request();

    final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
    final AndroidDeviceInfo info = await deviceInfoPlugin.androidInfo;
    PermissionStatus status;
    if ((info.version.sdkInt) >= 33) {
      status = await Permission.manageExternalStorage.request();
    } else {
      status = await Permission.storage.request();
    }

    Directory downloadsDir = Directory('/storage/emulated/0/Download');

    if (!downloadsDir.existsSync()) {
      print("Downloads folder not found!");
      return;
    }

    String filePath = "${downloadsDir.path}/FilteredList.xlsx";

    File(filePath)
      ..createSync(recursive: true)
      ..writeAsBytesSync(excelBytes);

    print("Excel file saved at $filePath");
    Fluttertoast.showToast(msg: "Excel file saved at $filePath");
  }

  void _downloadExcelWeb(List<int> excelBytes) {
    final blob = html.Blob([Uint8List.fromList(excelBytes)]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'FilteredList.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
    print("Excel file download initiated for web.");
  }

  Future<String?> _showDateOrMonthYearPickerDialog(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Date Type'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: const Text('Select Full Date (Day, Month, Year)'),
                  onTap: () {
                    Navigator.of(context).pop('fullDate');
                  },
                ),
                ListTile(
                  title: const Text('Select Month & Year (No Day)'),
                  onTap: () {
                    Navigator.of(context).pop('monthYear');
                  },
                ),
                ListTile(
                  title: const Text('Select Only Year'),
                  onTap: () {
                    Navigator.of(context).pop('year');
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(null);
              },
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  Future<DateTime?> showMonthYearPicker({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return MonthYearPickerDialog(
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
      },
    );
  }

  Future<DateTime?> showYearPicker({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return YearPickerDialog(
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
        );
      },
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
        cells: e.replaceProductStatus == true
            ? [
          DataGridCell<String>(columnName: 'orderId', value: e.id),
          DataGridCell<String>(
              columnName: 'orderedProductName',
              value: e.products!.first.replaceProductId == null
                  ? "N/A"
                  : e.products!.first.replaceProductId!.title),
          DataGridCell<String>(
              columnName: 'paintingCode',
              value: e.products!.first.replacePaintings!.first.paintingId ==
                  null
                  ? "N/A"
                  : e.products!.first.replacePaintings!.first.paintingId!
                  .paintingId
                  .toString()),
          DataGridCell<List<String>>(
              columnName: 'productImage',
              value: e.products!.first.replaceProductId == null
                  ? []
                  : e.products!.first.replaceProductId!.images),
          DataGridCell<OrdersModel>(columnName: 'view', value: e),
          DataGridCell<String>(
              columnName: 'customerName',
              value: e.userId!.firstName! + " " + e.userId!.lastName!),
          DataGridCell<String>(
              columnName: 'location', value: e.userId!.location!.area),
          DataGridCell<String>(
              columnName: 'deliveryDate',
              value: DateTime.parse(e.products!.first.bookingDate.toString())
                  .toIso8601String()
                  .split('T')[0]),
          DataGridCell<String>(
              columnName: 'orderStatus', value: e.status.toString()),
        ]
            : [
          DataGridCell<String>(columnName: 'orderId', value: e.id),
          DataGridCell<String>(
              columnName: 'orderedProductName',
              value: e.products!.first.productId == null
                  ? "N/A"
                  : e.products!.first.productId!.title),
          DataGridCell<String>(
              columnName: 'paintingCode',
              value: e.products!.first.paintings!.first.paintingId == null
                  ? "N/A"
                  : e.products!.first.paintings!.first.paintingId!.paintingId
                  .toString()),
          DataGridCell<List<String>>(
              columnName: 'productImage',
              value: e.products!.first.productId == null
                  ? []
                  : e.products!.first.productId!.images),
          DataGridCell<OrdersModel>(columnName: 'view', value: e),
          DataGridCell<String>(
              columnName: 'customerName',
              value: e.userId!.firstName! + " " + e.userId!.lastName!),
          DataGridCell<String>(
              columnName: 'location', value: e.userId!.location!.area),
          DataGridCell<String>(
              columnName: 'deliveryDate',
              value: DateTime.parse(e.products!.first.bookingDate.toString())
                  .toIso8601String()
                  .split('T')[0]),
          DataGridCell<String>(
              columnName: 'orderStatus', value: e.status.toString()),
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
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1.0),
                        ),
                        child: Image.network(
                          ApiConfig.imageUrl + images[index],
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.broken_image,
                              size: 40,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          } else if (e.columnName == 'view') {
            return Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () => onViewOrders(e.value),
                child: const Text(
                  "View",
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          } else if (e.columnName == 'orderStatus') {
            final status = e.value.toString();
            return Container(
              padding: const EdgeInsets.all(8.0),
              alignment: Alignment.center,
              child: Text(
                status,
                style: TextStyle(
                  color: status.toLowerCase() == 'completed'
                      ? Colors.green
                      : Colors.red,
                ),
                overflow: TextOverflow.ellipsis,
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