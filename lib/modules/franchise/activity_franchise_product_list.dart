import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/franchise/activity_franchise_product_details.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/widgets/OtherCustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/franchiseNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityFranchiseProductList extends HookConsumerWidget {
  const ActivityFranchiseProductList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productAsyncValue = ref.watch(productStateProvider);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(productStateProvider.notifier).fetchFranchiseProducts(context,ref);
      });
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

    void handleViewProduct(ProductsModel product) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ActivityFranchiseProductDetails(
            product: product,
          ),
        ),
      );
    }

    final productDataSource = ProductDataSource(
        productData: productState.products!,
        onViewProduct: handleViewProduct,
        ref: ref,
        context: context);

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
                                  columnName: 'id',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Product ID',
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
                                    padding: const EdgeInsets.only(left: 35,right: 20),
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
                                  columnName: 'paintingName',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Painting Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GridColumn(
                                  columnName: 'availableStock',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.only(left: 30,right: 20),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Available Stock\n(Current Month)',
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
                                  columnName: 'status',
                                  label: Container(
                                    color: Colors.grey.shade200,
                                    padding: const EdgeInsets.all(16),
                                    alignment: Alignment.center,
                                    child: const Text(
                                      'Status',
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
    _productData = productData.map<DataGridRow>((e) => DataGridRow(
      cells: [
        DataGridCell<String>(columnName: 'id', value: e.productId),
        DataGridCell<List<String>>(
            columnName: 'productImage', value: e.images),
        DataGridCell<String>(columnName: 'paintingName', value: e.title),
        DataGridCell<int>(
            columnName: 'availableStock', value: e.availablePaintings),
        DataGridCell<ProductsModel>(columnName: 'view', value: e),
        // DataGridCell<ProductsModel>(columnName: 'update', value: e),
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
          } else if (e.columnName == 'view') {
            return Container(
              margin:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              height: 10,
              width: 50,
              child: TextButton(
                onPressed: () => onViewProduct(e.value),
                child: const Text("View"),
              ),
            );
          } else if (e.columnName == 'status') {
            final product = e.value as ProductsModel;
            // bool status = product.status;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                height: 10,
                width: 50,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: product.status == true
                        ? KConstantColors.greenColor
                        : KConstantColors.darkRedColor,
                  ),
                ),
                child: Center(
                  child: Text(
                    product.status == true ? "Active" : "Inactive",
                    // style: TextStyle(
                    //   fontWeight: FontWeight.bold,
                    //   color: product.status == true
                    //       ? KConstantColors.greenColor
                    //       : KConstantColors.darkRedColor,
                    // ),
                  ),
                ),
              ),
            );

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
