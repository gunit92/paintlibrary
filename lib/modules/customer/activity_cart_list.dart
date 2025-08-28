import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/cart_order_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/cart_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityCartList extends HookConsumerWidget {
  ActivityCartList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth= ref.read(authStateProvider);
    useEffect(() {
      ref.read(cartStateProvider.notifier).fetchCart(context, ref);
      ref.read(cartStateProvider.notifier).orderDetailsFromCart(context, auth.userId.toString());
      return null;
    }, []);
    var cartProduct = ref.watch(cartStateProvider).cart;

    CartOrderModel? cart = ref.watch(cartStateProvider).cartOrderModel;

    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if(ResponsiveBreakpoints.of(context).isMobile)
              HomeAppbar(0),
              Container(
                height: 80,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Color(0xFFFFC341),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.2)  ,
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    )
                  ]
                ),
                  child: Row(
                    children: [
                      SizedBox(width: 5,),
                      Card(
                        elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.shopping_cart,size: 20,),
                          )),
                      SizedBox(width: 5,),
                      Text("My Cart ", maxLines: 1, style: KCustomTextStyle.kBold(context, FontSize.kNormal, Colors.black)),
                    ],
                  )),
              if (cartProduct != null)
                cartList(context, ref, cartProduct.products),
              Spacer(),
              if (cartProduct != null && cart?.orderTotal != null)
                Card(
                elevation: 4,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 5),
                        child: Row(
                          children: [
                            Text("Deliver To : ",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: KCustomTextStyle.kBold(context,
                                    FontSize.kSmall14, Colors.black)),
                            Flexible(
                              child: Text(
                                  cartProduct.deliverTo['address']
                                      .toString(),
                                  style: KCustomTextStyle.kSemiBold(context,
                                      FontSize.kReguler, Colors.black)),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 5),
                        child: Row(
                          children: [
                            Text("Total Price : ",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black)),
                            Flexible(
                              child: Text(
                                  cart!.orderTotal.toString(),
                                  style: KCustomTextStyle.kSemiBold(context, FontSize.kReguler, Colors.black)),
                            ),
                          ],
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 10),
                      //   child: Row(
                      //     children: [
                      //       Text(
                      //           "Subtotal ${cartProduct.products!.length} items: ",
                      //           maxLines: 1,
                      //           overflow: TextOverflow.ellipsis,
                      //           style: KCustomTextStyle.kBold(context,
                      //               FontSize.kSmall14, Colors.black)),
                      //       Text(
                      //           "₹ "+ "${cartProduct.cartTotal}",
                      //           style: KCustomTextStyle.kBold(context,
                      //               FontSize.kSmall14, Colors.green)),
                      //     ],
                      //   ),
                      // ),
                      // if (cart != null && orders.isNotEmpty)
                        InkWell(
                          onTap: () {
                            // Show confirmation dialog directly on tapping "Proceed to Buy"
                            var auth = ref.read(authStateProvider); // Read the auth state before showing the dialog
                            var cartItems = ref.read(cartStateProvider).cart;
                            if (cartItems!.products!.isEmpty) {
                              Fluttertoast.showToast(
                                msg: "Cart is empty",
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                              );
                              return;
                            }
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        "Are you sure to book the painting?",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: KCustomTextStyle.kBold(
                                          context,
                                          FontSize.kSmall14,
                                          Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              Navigator.of(context).pop(); // Close the dialog on Cancel
                                            },
                                            child: Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              // Place the order using the notifier
                                              ref.read(cartStateProvider.notifier).placeOrderCart(context, auth.userId.toString());
                                              Navigator.of(context).pop(); // Close the dialog
                                              Navigator.of(context).pop(); // Close the dialog
                                              context.goNamed(AppRouteAdmin.homepage.name); // Navigate to homepage
                                            },
                                            child: Text("Confirm"),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                            decoration: BoxDecoration(
                              color: KConstantColors.primaryColor,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                            ),
                            child: Text(
                              "Proceed to Buy",
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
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
    );
  }

  cartList(BuildContext context, WidgetRef ref, List<ProductsModel>? productsList) {
    return SizedBox(
      width: ResponsiveBreakpoints.of(context).isDesktop?MediaQuery.of(context).size.width*0.4:MediaQuery.of(context).size.width*0.95,
      height: ResponsiveBreakpoints.of(context).isDesktop?MediaQuery.of(context).size.height*0.65:MediaQuery.of(context).size.height*0.6,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        // physics: NeverScrollableScrollPhysics(),
        itemCount: productsList!.length,
        itemBuilder: (BuildContext context, int index) {
          ProductsModel product = productsList[index];
          return SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 150,
            child: Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              elevation: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                        child: Image.network(ApiConfig.imageUrl + product.images!.first,width: 80,height: 90,fit: BoxFit.cover,)),
                    SizedBox(width: 10,),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Text(product.title.toString(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kBold(
                                  context, FontSize.kSmall14, Colors.black)),
                          Text("${product.paintingType.toString()}/${product.size.toString()}/${product.frameType.toString()}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kSemiBold(
                                  context, FontSize.kReguler, Colors.black)),
                          SizedBox(height: 5,),
                          Text("Rental Months: ",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kBold(
                                  context, FontSize.kReguler, Colors.black)),
                          product.bookingMonths!=null && product.bookingMonths!.isNotEmpty?
                          Wrap(
                            children:
                            product.bookingMonths!.map((item)=> Text(item,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: KCustomTextStyle.kRegular(
                                    context, FontSize.kReguler, Colors.black))).toList(),
                          ):Text('NA'),

                          Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Spacer(),
                              // Text("₹ "+product.productPrice.toString(),
                              //     style: KCustomTextStyle.kBold(
                              //         context, FontSize.kSmall14, KConstantColors.primaryColor)),
                              InkWell(
                                onTap: (){
                                  ref.read(cartStateProvider.notifier).removeCart(context, ref, product.id!);
                                },
                                child: Card(
                                  color: KConstantColors.primaryColor,
                                    child:
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Icon(Icons.delete,size: 14,),
                                )),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
