import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/franchise_model.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/repositories/customer_repository_impl.dart';
import 'package:paint_lib/provider/franchise_delivery_boy_provider.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/provider/painting_provider.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/widgets/CustomAppBar.dart';
import 'package:paint_lib/widgets/navDrawer/adminNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class ActivityAdminOrdersDetails extends HookConsumerWidget {
  final OrdersModel orders;

   ActivityAdminOrdersDetails({super.key, required this.orders});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    useEffect(() {
      ref.read(franchiseDeliveryBoyStateProvider.notifier).fetchDeliveryBoyByFranchise(context, ref,orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString());
      ref.read(productStateProvider.notifier).fetchProductsForReplacement(context,orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString(),orders.products!.first.bookingDate!);
      return null;
    }, []);

    return Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : adminNavDrawer(index: 8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(8),
      ),
      body: _buildBody(context, orders, ref),
    );
  }
  final _pickupLocationController = TextEditingController();

  Widget _buildBody(
      BuildContext context, OrdersModel orders, WidgetRef ref) {
    _pickupLocationController.text=orders.pickupLocation??'';

    final deliveryP = ref.watch(franchiseDeliveryBoyStateProvider);
    final deliveryList = deliveryP.franchises;

    FranchiseModel? selectedOption;

    if(deliveryList!=null && orders.assignedDeliveryBoy!=null) {
      deliveryList.forEach((item){
        if(item.sId==orders.assignedDeliveryBoy!.sId){
          selectedOption=item;
        }
      });
    }

    ValueNotifier<bool> onEditDelivery = useState<bool>(orders.assignedDeliveryBoyStatus == false);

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
            SizedBox(width: 250, child: Text("${orders.products!.first.paintings!.first.paintingId!.paintingId.toString()}")),
          ],
        ),
      ),
      Row(
        mainAxisAlignment: ResponsiveBreakpoints.of(context).isDesktop ? MainAxisAlignment.end :  MainAxisAlignment.start,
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
        mainAxisAlignment: ResponsiveBreakpoints.of(context).isDesktop ? MainAxisAlignment.end :  MainAxisAlignment.start,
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
    final List<Widget> replaceTextInfoWidgets = orders.replaceProductStatus==true ? [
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
              width: 110, child: Text("${orders.products!.first.replaceProductId?.productId}")
          ),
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
            SizedBox(width: 250, child: Text("${orders.products!.first.replacePaintings?.first.paintingId?.paintingId.toString()}")),
          ],
        ),
      ),
      Row(
        mainAxisAlignment: ResponsiveBreakpoints.of(context).isDesktop ? MainAxisAlignment.end :  MainAxisAlignment.start,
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
          SizedBox(width: 110, child: Text("${orders.products!.first.replaceProductId!.category['category_name']}")),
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
          SizedBox(width: 110, child: Text("${orders.products!.first.replaceProductId!.paintingType}")),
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
            SizedBox(width: 110, child: Text("${orders.products!.first.replaceProductId!.canvaType}")),
          ],
        ),
      ),
      Row(
        mainAxisAlignment: ResponsiveBreakpoints.of(context).isDesktop ? MainAxisAlignment.end :  MainAxisAlignment.start,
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
          SizedBox(width: 110, child: Text("${orders.products!.first.replaceProductId!.size}")),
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
          SizedBox(width: 110, child: Text("${orders.products!.first.replaceProductId!.frameType}")),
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
            SizedBox(width: 150, child: Text("${orders.products!.first.replaceProductId!.artist}")),
          ],
        ),
      ),
    ]:[];

    final productList = ref.watch(productStateProvider).products;
    final selectedProduct = useState<ProductsModel?>(null);

    final paintingList = ref.watch(paintingStateProvider).paintings;
    final selectedPainting = useState<PaintingModel?>(null);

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
                                "Order Detail",
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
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
                                                                  width: 30,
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
                                if(orders.replaceProductStatus == true)
                                  ResponsiveRowColumnItem(child: Text("Replaced Product/Painting Details")),
                                if(orders.replaceProductStatus == true)
                                  ResponsiveRowColumnItem(
                                    child:Column(
                                      children: [
                                        ResponsiveRowColumn(
                                          layout: ResponsiveBreakpoints.of(context).isDesktop? ResponsiveRowColumnType.ROW : ResponsiveRowColumnType.COLUMN,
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
                                                        items: orders.products!.first.replaceProductId!.images!
                                                            .map((item) => Center(
                                                          child: Image.network(
                                                            ApiConfig.imageUrl + item, fit: BoxFit.cover,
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
                                                                orders.products!.first.replaceProductId!.title.toString(),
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
                                                              width: 30,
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
                                                      if(orders.replaceProductStatus == true)
                                                      Padding(
                                                        padding: const EdgeInsets.symmetric(horizontal: 8),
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
                                                                    mainAxisSpacing: 1,
                                                                    crossAxisSpacing: 1,
                                                                    childAspectRatio: 1
                                                                ),
                                                                itemCount:
                                                                replaceTextInfoWidgets
                                                                    .length,
                                                                itemBuilder:
                                                                    (BuildContext
                                                                context,
                                                                    int index) {
                                                                  return replaceTextInfoWidgets[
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
                                              ? MediaQuery.of(context).size.width * 0.19
                                              : MediaQuery.of(context).size.width * 0.90,
                                          height: 150,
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
                                                        width: 110,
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
                                          height: 150,
                                          child: Card(
                                            elevation: 5,
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      "Customer",
                                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                    ),
                                                    Divider(height: 5),
                                                    SizedBox(height: 5),
                                                    Column(
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                                            Expanded(
                                                              child: Text(
                                                                "${orders.userId!.firstName} ${orders.userId!.lastName}",
                                                              ),
                                                            ),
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
                                                            Expanded(
                                                              child: Text(
                                                                "${orders.userId!.mobNo}",
                                                              ),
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
                                                            Expanded(
                                                              child: Text(
                                                                "${orders.userId!.address}",softWrap: true,overflow: TextOverflow.ellipsis,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        SizedBox(height: 5),
                                                        Row(
                                                          children: [
                                                            SizedBox(
                                                              width: 60,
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
                                                            Expanded(
                                                              child: Text(
                                                                "${orders.userId!.email}",
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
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
                                          height: 150,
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
                                                        child: Text("${DateTime.parse(orders.products!.first.bookingEndDate.toString()).toIso8601String().split('T')[0]}"),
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
                                    height: 20,
                                  ),
                                ),
                                ResponsiveRowColumnItem(
                                  child: Visibility(
                                    visible: orders.assignedDeliveryBoy == false || onEditDelivery.value == true,
                                    child: ResponsiveRowColumn(
                                      layout: ResponsiveBreakpoints.of(context).isDesktop
                                          ? ResponsiveRowColumnType.ROW
                                          : ResponsiveRowColumnType.COLUMN,
                                      children: [
                                        ResponsiveRowColumnItem(
                                          child: SizedBox(
                                            width: ResponsiveBreakpoints.of(context).isDesktop
                                                ? MediaQuery.of(context).size.width * 0.19
                                                : MediaQuery.of(context).size.width * 0.90,
                                            height: 100,
                                            child: Card(
                                              elevation: 5,
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 7.0),
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      "Delivery Boy Names",
                                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                    ),
                                                    Divider(
                                                      height: 5,
                                                      // color: Colors.red,
                                                    ),
                                                    SizedBox(height: 5),
                                                    if (deliveryList != null)
                                                      SizedBox(
                                                        height: 50,
                                                        width: 300,
                                                        child: DropdownButtonFormField<FranchiseModel>(
                                                          isExpanded: true,
                                                          hint: Text(orders.assignedDeliveryBoy!=null?"${orders.assignedDeliveryBoy!.firstName} ${orders.assignedDeliveryBoy!.lastName},\n${orders.assignedDeliveryBoy!.location!.area}-\n${orders.assignedDeliveryBoy!.location!.pinCode}":'Select A Delivery Boy'),
                                                          value: selectedOption,
                                                          decoration: InputDecoration(
                                                            // hintMaxLines: 3,
                                                            // hintText: orders.assignedDeliveryBoy!=null?"${orders.assignedDeliveryBoy!.firstName} ${orders.assignedDeliveryBoy!.lastName},\n${orders.assignedDeliveryBoy!.location!.area}-\n${orders.assignedDeliveryBoy!.location!.pinCode}":'Select A Delivery Boy',
                                                            border: OutlineInputBorder(),
                                                          ),
                                                          items: deliveryList.map((FranchiseModel option) {
                                                            return DropdownMenuItem<FranchiseModel>(
                                                              value: option,
                                                              child: Text(
                                                                  "${option.firstName} ${option.lastName},\n${option.location!.area}-${option.location!.pinCode}"),
                                                            );
                                                          }).toList(),
                                                          onChanged: (FranchiseModel? newValue) {
                                                            selectedOption = newValue;
                                                          },
                                                        ),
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
                                                ? MediaQuery.of(context).size.width * 0.25
                                                : MediaQuery.of(context).size.width * 0.90,
                                            child: Card(
                                              elevation: 5,
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 10),
                                                child: Column(
                                                  children: [
                                                    Text(
                                                        "Enter Pickup Location",
                                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                    ),
                                                    Divider(
                                                      height: 5,
                                                    ),
                                                    TextFormField(
                                                      controller:_pickupLocationController,
                                                      maxLines: 3,
                                                      decoration: const InputDecoration(
                                                        hintText: "Enter Pickup Location",
                                                        border: OutlineInputBorder(),
                                                      ),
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
                                    rowMainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ResponsiveRowColumnItem(
                                          child: Visibility(
                                            visible: orders.assignedDeliveryBoyStatus == false || onEditDelivery.value == true,
                                            child: ElevatedButton(
                                                onPressed: () {
                                                  if (_pickupLocationController.text.isEmpty) {
                                                    // Show toast if the pickup location is empty
                                                    Fluttertoast.showToast(
                                                      msg: "Please enter the pickup location",
                                                      toastLength: Toast.LENGTH_SHORT,
                                                      gravity: ToastGravity.BOTTOM, // Position of the toast
                                                      backgroundColor: Colors.red,
                                                      textColor: Colors.white,
                                                      fontSize: 16.0,
                                                    );
                                                  } else {
                                                    // Proceed if the pickup location is not empty
                                                    onEditDelivery.value = false;
                                                    ref.read(ordersStateProvider.notifier).submitDeliveryBoy(
                                                      context,
                                                      orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString(),
                                                      selectedOption!.sId.toString(),
                                                      orders.orderId.toString(),
                                                      _pickupLocationController.text,
                                                    );
                                                    Future.delayed(Duration(seconds: 1)).then((val){
                                                      ref.read(ordersStateProvider.notifier).fetchOrders(context);
                                                      Navigator.pop(context);
                                                    });
                                                  }
                                                },
                                                child: Text("Submit to Delivery Boy")
                                            ),
                                          )
                                      ),
                                    ],
                                  ),
                                ),
                                  ResponsiveRowColumnItem(
                                    child: ResponsiveRowColumn(
                                      layout: ResponsiveBreakpoints.of(context).isDesktop
                                          ? ResponsiveRowColumnType.ROW
                                          : ResponsiveRowColumnType.COLUMN,
                                      rowMainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        if(selectedOption != null)
                                        ResponsiveRowColumnItem(
                                          child: Visibility(
                                            visible: orders.assignedDeliveryBoyStatus == true && onEditDelivery.value == false,
                                            child: SizedBox(
                                              width: ResponsiveBreakpoints.of(context).isDesktop
                                                  ? MediaQuery.of(context).size.width * 0.19
                                                  : MediaQuery.of(context).size.width * 0.90,
                                              // height: 130,
                                              child: Card(
                                                elevation: 5,
                                                child: Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Center(
                                                            child: Text(
                                                              "Delivery Boy Details",
                                                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                                            ),
                                                          ),
                                                          Visibility(
                                                            visible: orders.status!="Delivered" && orders.status!="Out for Delivery" && orders.status!="Received" ,
                                                            child: IconButton(
                                                                onPressed: (){
                                                                  onEditDelivery.value = true;
                                                                },
                                                                icon: Icon(Icons.edit)),
                                                          )
                                                        ],
                                                      ),
                                                      SizedBox(height: 5),
                                                      Divider(
                                                        height: 5,
                                                      ),
                                                      SizedBox(height: 5),
                                                      Row(
                                                        children: [
                                                          SizedBox(
                                                            width: 140,
                                                            child: Text(
                                                              "Delivery Boy Name",
                                                              style: TextStyle(fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: 10,
                                                              child: Text(
                                                                ":",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              )),

                                                        ],
                                                      ),
                                                      SizedBox(
                                                        width: 200,
                                                        child: Text(
                                                            "${selectedOption!.firstName.toString()} ${selectedOption!.lastName.toString()}"
                                                        ),
                                                      ),
                                                      SizedBox(height: 10),
                                                      Row(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          SizedBox(
                                                            width: 140,
                                                            child: Text(
                                                              "Pickup Location",
                                                              style: TextStyle(fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: 10,
                                                              child: Text(
                                                                ":",
                                                                style: TextStyle(fontWeight: FontWeight.bold),
                                                              )),
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        width: 200,
                                                        child: Text(_pickupLocationController.text),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ResponsiveRowColumnItem(
                                    child: SizedBox(
                                      height: 25,
                                    )
                                ),
                                ResponsiveRowColumnItem(
                                    child: Divider(
                                      height: 5,
                                    )
                                ),
                                ResponsiveRowColumnItem(
                                    child: ResponsiveRowColumn(
                                      layout: ResponsiveBreakpoints.of(context).isDesktop
                                        ? ResponsiveRowColumnType.ROW
                                        : ResponsiveRowColumnType.COLUMN,
                                      rowMainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ResponsiveRowColumnItem(
                                            child: SizedBox(
                                              height: 50,
                                            )
                                        ),
                                        ResponsiveRowColumnItem(
                                            child: Text("Replace Product/Painting Section",style: TextStyle(fontSize: 20),)
                                        ),
                                        ResponsiveRowColumnItem(
                                            child: SizedBox(
                                              height: 25,
                                            )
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
                                          child: ResponsiveRowColumn(
                                              layout: ResponsiveBreakpoints.of(context).isDesktop
                                                  ? ResponsiveRowColumnType.ROW
                                                  : ResponsiveRowColumnType.COLUMN,
                                              children: [
                                                if(orders.products!.first.productId!.status != "Delivered" && orders.products!.first.productId!.status != "Out for Delivery" && orders.products!.first.productId!.status != "Returned")
                                                  ResponsiveRowColumnItem(
                                                    child: SizedBox(
                                                      width: 300,
                                                      child: DropdownButtonFormField<ProductsModel>(
                                                        value: selectedProduct.value,
                                                        decoration: InputDecoration(
                                                          hintText: selectedProduct.value != null
                                                              ? "${selectedProduct.value?.title} (${selectedProduct.value?.productId})"
                                                              : 'Select a Product',
                                                          border: OutlineInputBorder(),
                                                        ),
                                                        items: productList?.map((ProductsModel product) {
                                                          return DropdownMenuItem<ProductsModel>(
                                                            value: product,
                                                            child: Text("${product.title} (${product.productId})"),
                                                          );
                                                        }).toList(),
                                                        onChanged: (ProductsModel? newValue) {
                                                          selectedProduct.value = newValue;
                                                          ref.read(paintingStateProvider.notifier).fetchPaintingsForReplacement(context,selectedProduct.value!.id.toString(),orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString(),orders.products!.first.bookingDate!);
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                ResponsiveRowColumnItem(
                                                    child: SizedBox(
                                                        width: 25,
                                                        height: ResponsiveBreakpoints.of(context).isDesktop ? 0 : 20,
                                                    )
                                                ),
                                                if(paintingList != null && paintingList.isNotEmpty)
                                                  ResponsiveRowColumnItem(
                                                    child: SizedBox(
                                                        width: 300,
                                                        child:  DropdownButtonFormField<PaintingModel>(
                                                          value: selectedPainting.value,
                                                          decoration: InputDecoration(
                                                            hintText: selectedPainting.value != null
                                                                ? "${selectedPainting.value?.paintingSet} (${selectedPainting.value?.paintingId})"
                                                                : 'Select a Replacement Painting',
                                                            border: OutlineInputBorder(),
                                                          ),
                                                          items: paintingList.map((PaintingModel painting) {
                                                            return DropdownMenuItem<PaintingModel>(
                                                              value: painting,
                                                              child: Text("${painting.paintingSet} (${painting.paintingId})"),
                                                            );
                                                          }).toList(),
                                                          onChanged: (PaintingModel? newValue) {
                                                            selectedPainting.value = newValue;
                                                          },
                                                        )
                                                    ),
                                                  ),
                                                if(paintingList == null || paintingList.isEmpty)
                                                  ResponsiveRowColumnItem(
                                                    child: Container(
                                                        width: 300,
                                                        child: Text("No paintings available")
                                                    ),
                                                  ),
                                                ResponsiveRowColumnItem(
                                                    child: SizedBox(
                                                        width: 25,
                                                        height: ResponsiveBreakpoints.of(context).isDesktop ? 0 : 20,
                                                    )
                                                ),
                                                if(selectedProduct.value != null && selectedPainting.value != null)
                                                  ResponsiveRowColumnItem(
                                                    child: SizedBox(
                                                      width: 200,
                                                      child: ElevatedButton(
                                                          onPressed: (){
                                                            if(selectedProduct.value!.id == orders.products!.first.id){
                                                              ref.read(productStateProvider.notifier).replaceFullProduct(context,orders.orderId.toString(),orders.products!.first.id.toString(),selectedPainting.value!.id.toString(),orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString()).then((v){
                                                                ref.read(ordersStateProvider.notifier).fetchOrders(context);

                                                              });
                                                            }else{
                                                              ref.read(productStateProvider.notifier).replaceFullProduct(context,orders.orderId.toString(),selectedProduct.value!.id.toString(),selectedPainting.value!.id.toString(),orders.products!.first.paintings!.first.paintingId!.franchiseOwner!.sId.toString()).then((v){
                                                                ref.read(ordersStateProvider.notifier).fetchOrders(context);

                                                              });}
                                                          },
                                                          child: Text("Replace")),
                                                    ),
                                                  ),
                                              ]
                                          ),
                                        ),
                                      ],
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