import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityAdminProductList extends HookConsumerWidget {
  const ActivityAdminProductList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsyncValue = ref.watch(productStateProvider);

    useEffect(() {
      ref.read(productStateProvider.notifier).fetchProducts(context);
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 7),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(7),
      ),
      body: _buildBody(context, productAsyncValue, ref),
    );
  }

  Widget _buildBody(
      BuildContext context, ProductState productState, WidgetRef ref) {
    void handleViewProduct(ProductsModel product) {
      context.pushNamed(AppRouteAdmin.productDetails.name, extra: product);
    }

    final productDataSource = ProductDataSource(
        productData: productState.products ?? [],
        onViewProduct: handleViewProduct,
        ref: ref,
        context: context);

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
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(width: 16),
                            const Text(
                              "All Products",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {
                                context.goNamed(AppRouteAdmin.addProducts.name);
                              },
                              child: const Text("Add Product"),
                            ),
                            const SizedBox(width: 16),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: MediaQuery.of(context).size.height * 0.74,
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
                                  source: productDataSource,
                                  columns: <GridColumn>[
                                    GridColumn(
                                      columnName: 'id',
                                      width: 150, // CHANGE: Increased width from 120 to 150
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Product ID',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'productImage',
                                      width: 200, // CHANGE: Increased width from 120 to 200 for images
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
                                      columnName: 'paintingName',
                                      width: 180, // CHANGE: Increased width from 120 to 180
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Painting Name',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'availableStock',
                                      width: 150, // CHANGE: Increased width from 120 to 150
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Total Paintings',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'view',
                                      width: 150, // CHANGE: Increased width from 120 to 150
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'View',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'update',
                                      width: 150, // CHANGE: Increased width from 120 to 150
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Update',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                    GridColumn(
                                      columnName: 'status',
                                      width: 150, // CHANGE: Increased width from 120 to 150
                                      label: Container(
                                        color: Colors.grey.shade200,
                                        padding: const EdgeInsets.all(8),
                                        alignment: Alignment.center,
                                        child: const Text(
                                          'Status',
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
                                    child: productState.error != null
                                        ? Text(
                                      "Error: ${productState.error}",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red,
                                      ),
                                    )
                                        : (productState.products == null ||
                                        productState.products!.isEmpty)
                                        ? Text(
                                      "No products found",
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

class ProductDataSource extends DataGridSource {
  final void Function(ProductsModel product) onViewProduct;

  final WidgetRef ref;
  final BuildContext context;

  ProductDataSource({
    required List<ProductsModel> productData,
    required this.onViewProduct,
    required this.ref,
    required this.context,
  }) {
    _productData = productData
        .map<DataGridRow>(
          (e) => DataGridRow(
        cells: [
          DataGridCell<String>(columnName: 'id', value: e.productId),
          DataGridCell<List<String>>(
              columnName: 'productImage', value: e.images),
          DataGridCell<String>(columnName: 'paintingName', value: e.title),
          DataGridCell<int>(
              columnName: 'availableStock', value: e.quantity),
          DataGridCell<ProductsModel>(columnName: 'view', value: e),
          DataGridCell<ProductsModel>(columnName: 'update', value: e),
          DataGridCell<ProductsModel>(columnName: 'status', value: e),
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
            return Container(
              padding: const EdgeInsets.only(left:50,right: 1),
              alignment: Alignment.center,
              child: (images == null || images.isEmpty)
                  ? const Text(
                'N/A',
                overflow: TextOverflow.ellipsis,
              )
                  : SizedBox(
                height: 80,
                width: 120, // CHANGE: Set explicit width to match column width
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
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
                          height: 80,
                          width: 70,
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
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                margin: ResponsiveBreakpoints.of(context).isDesktop
                    ? const EdgeInsets.symmetric(horizontal: 24, vertical: 16)
                    : EdgeInsets.zero,
                height: 10,
                width: 50,
                child: TextButton(
                  onPressed: () => onViewProduct(e.value),
                  child: const Text(
                    "View",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          } else if (e.columnName == 'status') {
            final product = e.value as ProductsModel;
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
                      color: product.status == true
                          ? KConstantColors.greenColor
                          : KConstantColors.darkRedColor),
                ),
                child: InkWell(
                  onTap: () async {
                    product.status = product.status == true ? false : true;
                    await ref.read(productStateProvider.notifier).toggleProduct(
                        context, product.id!, product.status!, ref);
                  },
                  child: Center(
                    child: Text(
                      product.status == true ? "Active" : "Inactive",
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