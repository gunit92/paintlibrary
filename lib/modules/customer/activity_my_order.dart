import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/add_painting_model.dart';
import 'package:paint_lib/core/data/models/order_product_model.dart';
import 'package:paint_lib/core/data/models/orders_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:paint_lib/widgets/navDrawer/customerNavDrawer.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ActivityMyOrder extends HookConsumerWidget {
  ActivityMyOrder({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(ordersStateProvider.notifier).myOrders(context, ref);
      return null;
    }, []);
    var orders = ref.watch(ordersStateProvider).orderss;
    ValueNotifier<OrdersModel>? item = orders!=null ? useState<OrdersModel>(orders.first) : null;
    TextEditingController _reviewController=TextEditingController();

    return ResponsiveBreakpoints.of(context).isDesktop ? Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : customerNavDrawer(index: 1),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: HomeAppbar(1),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: 300,
            child: Column(
              children: [
                // HomeAppbar(),
                Container(
                  height: 80,
                  alignment: Alignment.center,
                    color: Color(0xFFF1F0F0),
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
                        Text("My Orders ", maxLines: 1, style: KCustomTextStyle.kBold(context, FontSize.kNormal, Colors.black)),
                      ],
                    )),
               SizedBox(height: 10,),
                if(orders!=null)
                SizedBox(
                  height: MediaQuery.of(context).size.height*0.75,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    // physics: NeverScrollableScrollPhysics(),
                    itemCount: orders.length,
                    itemBuilder: (BuildContext context, int index) {
                      OrdersModel order = orders[index];
                      String formattedDate = order.orderDate!=null?DateFormat('dd-MM-yyyy').format(order.orderDate??DateTime.now()):'';

                      return SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 120,
                        child: InkWell(
                          onTap: (){
                            item?.value=order;
                          },
                          child: Card(
                            margin: EdgeInsets.symmetric(vertical: 8),
                            elevation: 4,
                            color: item?.value==order?KConstantColors.lightCardColor:Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        children: [
                                          Text(order.id.toString(),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: KCustomTextStyle.kBold(
                                                  context, FontSize.kSmall14, Colors.black)),
                                        ],
                                      ),
                                      Text(
                                          order.status.toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: KCustomTextStyle.kBold(
                                              context, FontSize.kSmall14, Colors.black)
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  SizedBox(
                                    width: 200,
                                    height: 45,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: order.products!.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        ProductsModel item= order.products![index].productId!;
                                        return ClipRRect(
                                            borderRadius: BorderRadius.circular(10),
                                            child: Image.network(
                                              ApiConfig.imageUrl + item.images!.first, width: 40,
                                              height: 40,
                                              fit: BoxFit.cover,));
                                      }, ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      Text("Order date:   ",
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: KCustomTextStyle.kBold(
                                              context, FontSize.kSmall14, KConstantColors.blackColor)),
                                      Text(formattedDate,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: KCustomTextStyle.kBold(
                                              context, FontSize.kSmall14, KConstantColors.blackColor)),
                                    ],
                                  ),

                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     Text("₹ "+product.productPrice.toString(),
                                  //         style: KCustomTextStyle.kBold(
                                  //             context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                  //     InkWell(
                                  //       onTap: (){
                                  //         ref.read(cartStateProvider.notifier).removeCart(context, ref, product.id!);
                                  //       },
                                  //       child: Card(
                                  //         color: KConstantColors.primaryColor,
                                  //           child:
                                  //       Padding(
                                  //         padding: const EdgeInsets.all(8.0),
                                  //         child: Icon(Icons.delete,size: 14,),
                                  //       )),
                                  //     )
                                  //   ],
                                  // ),

                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
          if(item!=null)
            Card(
            elevation: 5,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
              width: MediaQuery.of(context).size.width*0.7,
              height: MediaQuery.of(context).size.height,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Order Details",style: KCustomTextStyle.kBold(context, FontSize.kNormal),),
                 SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.value.id.toString(),style: KCustomTextStyle.kSemiBold(context, FontSize.kSmall14),),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                        decoration: BoxDecoration(
                          color: KConstantColors.primaryColor,
                          borderRadius: BorderRadius.circular(10)
                        ),
                          child: Text(item.value.status.toString(),style: KCustomTextStyle.kSemiBold(context, FontSize.kXLarge),)),
                    ],
                  ),
                  SizedBox(height: 30,),
                  // Text("Product",style: KCustomTextStyle.kBold(context, FontSize.kSmall14),),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: item.value.products!.length,
                      itemBuilder: (BuildContext context, int index) {
                        ProductsModel product=item.value.products![index].productId!;
                        PaintingModel painting=item.value.products![index].paintings!.first.paintingId!;
                        OrderProductsModel opm = item.value.products![index];
                        OrdersModel om = item.value;
                      return SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 122,
                        child: Card(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          elevation: 5,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(ApiConfig.imageUrl + product.images!.first,width: 100,height: 90,fit: BoxFit.cover,)),
                                SizedBox(width: 10,),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Row(
                                      children: [
                                        Text("Product Name ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 20,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(product.title.toString(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                    SizedBox(height: 5,),
                                    Row(
                                      children: [
                                        Text("Painting ID",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 47,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(painting.paintingId.toString(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                    SizedBox(height: 5,),
                                    Row(
                                      children: [
                                        Text("Artist",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 82,),
                                        Text(": ",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(product.artist.toString(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(""),
                                        // Spacer(),
                                        InkWell(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                int? _rating;
                                                return AlertDialog(
                                                  title: Center(child: Text("How Is Your Order?")),
                                                  content: Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Text("Please take a moment to rate and review"),
                                                      SizedBox(height: 16),
                                                      RatingBar.builder(
                                                        minRating: 1,
                                                        direction: Axis.horizontal,
                                                        // allowHalfRating: true,
                                                        itemCount: 5,
                                                        itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                                                        itemBuilder: (context, _) => Icon(
                                                          Icons.star,
                                                          color: Colors.orange,
                                                        ),
                                                        onRatingUpdate: (rating) {
                                                          _rating = rating.toInt();
                                                          print('Rating: $rating');
                                                        },
                                                      ),
                                                      SizedBox(height: 16),
                                                      TextFormField(
                                                        controller: _reviewController,
                                                        maxLines: 3,
                                                        decoration: InputDecoration(
                                                          hintText: "Type review...(Optional)",
                                                          border: OutlineInputBorder(),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  actions: [
                                                    TextButton(
                                                      onPressed: () {
                                                        Navigator.of(context).pop(); // Close the dialog
                                                      },
                                                      child: Text("Cancel"),
                                                    ),
                                                    ElevatedButton(
                                                      onPressed: () {
                                                        if (_rating == null) {
                                                          // Show a toast if no rating is given
                                                          Fluttertoast.showToast(
                                                            msg: "Please provide a star rating before submitting!",
                                                            toastLength: Toast.LENGTH_SHORT,
                                                            gravity: ToastGravity.BOTTOM,
                                                            backgroundColor: Colors.red,
                                                            textColor: Colors.white,
                                                            fontSize: 16.0,
                                                            timeInSecForIosWeb: 3,
                                                          );
                                                        } else {
                                                          ref.read(ordersStateProvider.notifier).postRating(context, product.id.toString(),_rating!, _reviewController.text, ref);
                                                          Navigator.of(context).pop();
                                                        }
                                                      },
                                                      child: Text("Submit"),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                          child: Text(
                                            "Leave us a Review",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black),
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  width: 100,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Row(
                                      children: [
                                        Text("Category",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 20,),
                                        SizedBox(width: 15,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        SizedBox(
                                          width: 100,
                                          child: Text(product.category['category_name'],
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: KCustomTextStyle.kBold(
                                                  context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5,),
                                    Row(
                                      children: [
                                        Text("Rent ",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 60,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(om.orderTotal.toString(),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                    SizedBox(height: 5,),
                                    Row(
                                      children: [
                                        Text("Order Date ",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 20,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(om.orderDate.toString().substring(0,10),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 100,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Row(
                                      children: [
                                        Text("Delivery Date ",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 20,),
                                        SizedBox(width: 6,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(opm.bookingDate.toString().substring(0,10),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                    SizedBox(height: 5,),
                                    Row(
                                      children: [
                                        Text("Return Date ",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 35,),
                                        Text(": ",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, Colors.black)),
                                        SizedBox(width: 5,),
                                        Text(opm.bookingEndDate.toString().substring(0,10),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: KCustomTextStyle.kBold(
                                                context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    ),
                  ),
                  SizedBox(height: 20,),
                  if(item.value.otp != null)
                  Text("Your OTP is : "+item.value.otp.toString(),style: TextStyle(fontSize: 32),),
                  // if(orders.replaceProductStatus == true)
                  //   ResponsiveRowColumnItem(
                  //       child:Column(
                  //         children: [
                  //           ResponsiveRowColumn(
                  //             layout: ResponsiveBreakpoints.of(context).isDesktop? ResponsiveRowColumnType.ROW :  ResponsiveRowColumnType.COLUMN,
                  //             children: [
                  //               ResponsiveRowColumnItem(
                  //                 child: Card(
                  //                   elevation: 5,
                  //                   child: Container(
                  //                     // decoration: BoxDecoration(
                  //                     //   color: Colors.black12,
                  //                     //   border: Border.all(
                  //                     //       width: 4,
                  //                     //       color: Colors.black54),
                  //                     // ),
                  //                     width: ResponsiveBreakpoints.of(context).isDesktop
                  //                         ? MediaQuery.of(context).size.width * 0.18
                  //                         : MediaQuery.of(context).size.width * 0.50,
                  //
                  //                     height: 200,
                  //                     child: Padding(
                  //                       padding:
                  //                       const EdgeInsets.only(
                  //                           left: 12, right: 12),
                  //                       child: Center(
                  //                         child: CarouselSlider(
                  //                           options: CarouselOptions(
                  //                               height: 195,
                  //                               viewportFraction:
                  //                               1.0),
                  //                           items: orders.products!.first.replaceProductId!.images!
                  //                               .map((item) => Center(
                  //                             child: Image.network(
                  //                               ApiConfig.imageUrl + item, fit: BoxFit.cover,
                  //                               width: 250,
                  //                             ),
                  //                           ))
                  //                               .toList(),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //               ResponsiveRowColumnItem(
                  //                 child: const SizedBox(
                  //                   width: 8,
                  //                 ),
                  //               ),
                  //               ResponsiveRowColumnItem(
                  //                 child: Card(
                  //                   elevation: 5,
                  //                   shadowColor: Colors.grey,
                  //                   child: Container(
                  //                     width: ResponsiveBreakpoints.of(context).isDesktop
                  //                         ? MediaQuery.of(context).size.width * 0.58
                  //                         : MediaQuery.of(context).size.width,
                  //                     height: 200,
                  //                     child: Column(
                  //                       mainAxisAlignment:
                  //                       MainAxisAlignment.center,
                  //                       crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                       children: [
                  //                         Padding(
                  //                           padding: const EdgeInsets
                  //                               .symmetric(
                  //                               horizontal: 8),
                  //                           child: Row(
                  //                             mainAxisAlignment:
                  //                             MainAxisAlignment
                  //                                 .spaceBetween,
                  //                             children: [
                  //                               Flexible(
                  //                                 child: Text(
                  //                                   orders.products!.first.replaceProductId!.title.toString(),
                  //                                   style:
                  //                                   const TextStyle(
                  //                                     fontSize: 22,
                  //                                     fontWeight:
                  //                                     FontWeight
                  //                                         .bold,
                  //                                   ),
                  //                                 ),
                  //                               ),
                  //                               const SizedBox(
                  //                                 width: 30,
                  //                               ),
                  //                               Text(
                  //                                 "Order ID : ${orders.id}",
                  //                                 style: TextStyle(
                  //                                     fontWeight:
                  //                                     FontWeight
                  //                                         .w700),
                  //                               )
                  //                             ],
                  //                           ),
                  //                         ),
                  //                         const Divider(
                  //                           color: Colors.blueGrey,
                  //                         ),
                  //                         const SizedBox(
                  //                           height: 2,
                  //                         ),
                  //                         if(orders.replaceProductStatus == true)
                  //                           Padding(
                  //                             padding: const EdgeInsets.symmetric(horizontal: 8),
                  //                             child: SingleChildScrollView(
                  //                               scrollDirection: Axis.horizontal,
                  //                               child: SizedBox(
                  //                                 // color: Colors.amber,
                  //                                 height: MediaQuery.of(context).size.height * 0.148,
                  //                                 width: ResponsiveBreakpoints.of(context).isDesktop
                  //                                     ? MediaQuery.of(context).size.width * 0.55
                  //                                     : MediaQuery.of(context).size.width * 1.3,
                  //                                 child: GridView.builder(
                  //                                     shrinkWrap: true,
                  //                                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //                                         mainAxisExtent:
                  //                                         18,
                  //                                         crossAxisCount:
                  //                                         ResponsiveBreakpoints.of(context).isDesktop ? 3 : 2,
                  //                                         mainAxisSpacing: 1,
                  //                                         crossAxisSpacing: 1,
                  //                                         childAspectRatio: 1
                  //                                     ),
                  //                                     itemCount:
                  //                                     replaceTextInfoWidgets
                  //                                         .length,
                  //                                     itemBuilder:
                  //                                         (BuildContext
                  //                                     context,
                  //                                         int index) {
                  //                                       return replaceTextInfoWidgets[
                  //                                       index];
                  //                                     }),
                  //                               ),
                  //                             ),
                  //                           ),
                  //                       ],
                  //                     ),
                  //                   ),
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //           const SizedBox(
                  //             height: 25,
                  //           ),
                  //         ],
                  //       )
                  //   ),
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      itemCount: item.value.products!.length,
                      itemBuilder: (BuildContext context, int index) {
                        ProductsModel product=item.value.products![index].productId!;
                        // PaintingModel painting=item.value.products![index].paintings!.first.paintingId!;
                        OrderProductsModel opm = item.value.products![index];
                        OrdersModel om = item.value;
                        if(om.replaceProductStatus == true)
                        return Column(
                          children: [
                            ResponsiveRowColumnItem(child: Text("Replaced Product/Painting Details",style: TextStyle(fontSize: 25),)),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: 122,
                              child: Card(
                                margin: EdgeInsets.symmetric(vertical: 8),
                                elevation: 5,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: Image.network(ApiConfig.imageUrl + om.products![index].replaceProductId!.images!.first,width: 100,height: 90,fit: BoxFit.cover,)),
                                      SizedBox(width: 10,),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Row(
                                            children: [
                                              Text("Product Name ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 20,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(om.products![index].replaceProductId!.title.toString(),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Text("Painting ID",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 47,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(om.products![index].replacePaintings![index].paintingId!.paintingId.toString(),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Text("Artist",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 82,),
                                              Text(": ",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(om.products![index].replaceProductId!.artist.toString(),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                          SizedBox(height: 5),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(""),
                                              // Spacer(),
                                              InkWell(
                                                onTap: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      int? _rating;
                                                      return AlertDialog(
                                                        title: Center(child: Text("How Is Your Order?")),
                                                        content: Column(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Text("Please take a moment to rate and review"),
                                                            SizedBox(height: 16),
                                                            RatingBar.builder(
                                                              minRating: 1,
                                                              direction: Axis.horizontal,
                                                              // allowHalfRating: true,
                                                              itemCount: 5,
                                                              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                                                              itemBuilder: (context, _) => Icon(
                                                                Icons.star,
                                                                color: Colors.orange,
                                                              ),
                                                              onRatingUpdate: (rating) {
                                                                _rating = rating.toInt();
                                                                print('Rating: $rating');
                                                              },
                                                            ),
                                                            SizedBox(height: 16),
                                                            TextFormField(
                                                              controller: _reviewController,
                                                              maxLines: 3,
                                                              decoration: InputDecoration(
                                                                hintText: "Type review...(Optional)",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () {
                                                              Navigator.of(context).pop(); // Close the dialog
                                                            },
                                                            child: Text("Cancel"),
                                                          ),
                                                          ElevatedButton(
                                                            onPressed: () {
                                                              if (_rating == null) {
                                                                // Show a toast if no rating is given
                                                                Fluttertoast.showToast(
                                                                  msg: "Please provide a star rating before submitting!",
                                                                  toastLength: Toast.LENGTH_SHORT,
                                                                  gravity: ToastGravity.BOTTOM,
                                                                  backgroundColor: Colors.red,
                                                                  textColor: Colors.white,
                                                                  fontSize: 16.0,
                                                                  timeInSecForIosWeb: 3,
                                                                );
                                                              } else {
                                                                ref.read(ordersStateProvider.notifier).postRating(context, product.id.toString(),_rating!, _reviewController.text, ref);
                                                                Navigator.of(context).pop();
                                                              }
                                                            },
                                                            child: Text("Submit"),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Text(
                                                  "Leave us a Review",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black),
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        width: 100,
                                      ),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Row(
                                            children: [
                                              Text("Category",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 20,),
                                              SizedBox(width: 15,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                width: 100,
                                                child: Text(om.products![index].replaceProductId!.category['category_name'],
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: KCustomTextStyle.kBold(
                                                        context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Text("Rent ",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 60,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(om.orderTotal.toString(),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Text("Order Date ",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 20,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(om.orderDate.toString().substring(0,10),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 100,
                                      ),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Row(
                                            children: [
                                              Text("Delivery Date ",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 20,),
                                              SizedBox(width: 6,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(opm.bookingDate.toString().substring(0,10),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Text("Return Date ",
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 35,),
                                              Text(": ",
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, Colors.black)),
                                              SizedBox(width: 5,),
                                              Text(opm.bookingEndDate.toString().substring(0,10),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: KCustomTextStyle.kBold(
                                                      context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          if(item == null)
            Expanded(
              child: Center(child: Text("Orders not found")),
            )
        ],
      ),
    )
        :
    Scaffold(
      endDrawer: ResponsiveBreakpoints.of(context).isDesktop
          ? null
          : customerNavDrawer(index: 1),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: ResponsiveBreakpoints.of(context).isMobile
            ? Container(
          margin: const EdgeInsets.only(top: 35), // apply margin top only on mobile
          child: HomeAppbar(2),
        )
            : HomeAppbar(2),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(

          children: [

            Container(
              height: 80,
              alignment: Alignment.center,
              color: Color(0xFFF1F0F0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Card(
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.shopping_cart, size: 20),
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(

                    "My Orders ",
                    maxLines: 1,
                    style: KCustomTextStyle.kBold(context, FontSize.kNormal, Colors.black),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            if (orders != null)
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.75,
                child: ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: orders.length,
                  itemBuilder: (BuildContext context, int index) {
                    OrdersModel order = orders[index];
                    String formattedDate = order.orderDate != null
                        ? DateFormat('dd-MM-yyyy').format(order.orderDate ?? DateTime.now())
                        : '';

                    return SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 120,
                      child: InkWell(
                        onTap: () {
                          item?.value = order;
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                contentPadding: EdgeInsets.zero,
                                content: SizedBox(
                                  width: MediaQuery.of(context).size.width * 0.9,
                                  height: MediaQuery.of(context).size.height * 0.8,
                                  child: Scrollbar(
                                    child: SingleChildScrollView(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (item != null)
                                            Card(
                                              elevation: 5,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Order Details",
                                                      style: KCustomTextStyle.kBold(context, FontSize.kNormal),
                                                    ),
                                                    SizedBox(height: 10),
                                                    Text(
                                                      item.value.id.toString(),
                                                      style: KCustomTextStyle.kSemiBold(context, FontSize.kSmall14),
                                                    ),
                                                    SizedBox(height: 10),
                                                    Container(
                                                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: KConstantColors.primaryColor,
                                                        borderRadius: BorderRadius.circular(10),
                                                      ),
                                                      child: Text(
                                                        item.value.status.toString(),
                                                        style: KCustomTextStyle.kSemiBold(context, FontSize.kXLarge),
                                                      ),
                                                    ),
                                                    SizedBox(height: 20),
                                                    SizedBox(
                                                      height: MediaQuery.of(context).size.height * 0.6,
                                                      child: ListView.builder(
                                                        shrinkWrap: true,
                                                        physics: ClampingScrollPhysics(),
                                                        itemCount: item.value.products!.length,
                                                        itemBuilder: (BuildContext context, int index) {
                                                          ProductsModel product = item.value.products![index].productId!;
                                                          PaintingModel painting = item.value.products![index].paintings!.first.paintingId!;
                                                          OrderProductsModel opm = item.value.products![index];
                                                          OrdersModel om = item.value;
                                                          return SizedBox(
                                                            width: MediaQuery.of(context).size.width,
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Row(
                                                                  children: [
                                                                    ClipRRect(
                                                                      borderRadius: BorderRadius.circular(10),
                                                                      child: Image.network(
                                                                        ApiConfig.imageUrl + product.images!.first,
                                                                        width: 90,
                                                                        height: 150,
                                                                        fit: BoxFit.cover,
                                                                      ),
                                                                    ),
                                                                    SizedBox(width: 5),
                                                                    if (item.value.otp != null)
                                                                      Text(
                                                                        "Your OTP is : " + item.value.otp.toString(),
                                                                        style: TextStyle(fontSize: 14),
                                                                      ),
                                                                  ],
                                                                ),
                                                                SizedBox(width: 10),
                                                                Column(
                                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                  mainAxisSize: MainAxisSize.max,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Product Name ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        SizedBox(
                                                                          width: 110,
                                                                          child: Text(
                                                                            product.title.toString(),
                                                                            maxLines: 2,
                                                                            overflow: TextOverflow.visible,
                                                                            softWrap: true,
                                                                            style: KCustomTextStyle.kBold(
                                                                              context,
                                                                              FontSize.kSmall14,
                                                                              KConstantColors.primaryColor,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Painting ID",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 30),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          painting.paintingId.toString(),
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Artist",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 64),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          product.artist.toString(),
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.visible,
                                                                          softWrap: true,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Category",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 42),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        SizedBox(
                                                                          width: 100,
                                                                          child: Text(
                                                                            product.category['category_name'],
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: KCustomTextStyle.kBold(
                                                                              context,
                                                                              FontSize.kSmall14,
                                                                              KConstantColors.primaryColor,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Rent ",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 67),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          om.orderTotal.toString(),
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Order Date ",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 27),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          om.orderDate.toString().substring(0, 10),
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Delivery Date ",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 10),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          opm.bookingDate.toString().substring(0, 10),
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 5),
                                                                    Row(
                                                                      children: [
                                                                        Text(
                                                                          "Return Date ",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 19),
                                                                        Text(
                                                                          ": ",
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                        ),
                                                                        SizedBox(width: 5),
                                                                        Text(
                                                                          opm.bookingEndDate.toString().substring(0, 10),
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: KCustomTextStyle.kBold(
                                                                            context,
                                                                            FontSize.kSmall14,
                                                                            KConstantColors.primaryColor,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 30),
                                                                    Row(
                                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                                      children: [
                                                                        Text(""),
                                                                        InkWell(
                                                                          onTap: () {
                                                                            showDialog(
                                                                              context: context,
                                                                              builder: (BuildContext context) {
                                                                                int? _rating;
                                                                                return AlertDialog(
                                                                                  title: Center(child: Text("How Is Your Order?")),
                                                                                  content: Column(
                                                                                    mainAxisSize: MainAxisSize.min,
                                                                                    children: [
                                                                                      Text("Please take a moment to rate and review"),
                                                                                      SizedBox(height: 16),
                                                                                      RatingBar.builder(
                                                                                        minRating: 1,
                                                                                        direction: Axis.horizontal,
                                                                                        itemCount: 5,
                                                                                        itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                                                                                        itemBuilder: (context, _) => Icon(
                                                                                          Icons.star,
                                                                                          color: Colors.orange,
                                                                                        ),
                                                                                        onRatingUpdate: (rating) {
                                                                                          _rating = rating.toInt();
                                                                                          print('Rating: $rating');
                                                                                        },
                                                                                      ),
                                                                                      SizedBox(height: 16),
                                                                                      TextFormField(
                                                                                        controller: _reviewController,
                                                                                        maxLines: 3,
                                                                                        decoration: InputDecoration(
                                                                                          hintText: "Type review...(Optional)",
                                                                                          border: OutlineInputBorder(),
                                                                                        ),
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                                  actions: [
                                                                                    TextButton(
                                                                                      onPressed: () {
                                                                                        Navigator.of(context).pop();
                                                                                      },
                                                                                      child: Text("Cancel"),
                                                                                    ),
                                                                                    ElevatedButton(
                                                                                      onPressed: () {
                                                                                        if (_rating == null) {
                                                                                          Fluttertoast.showToast(
                                                                                            msg: "Please provide a star rating before submitting!",
                                                                                            toastLength: Toast.LENGTH_SHORT,
                                                                                            gravity: ToastGravity.BOTTOM,
                                                                                            backgroundColor: Colors.red,
                                                                                            textColor: Colors.white,
                                                                                            fontSize: 16.0,
                                                                                            timeInSecForIosWeb: 3,
                                                                                          );
                                                                                        } else {
                                                                                          ref.read(ordersStateProvider.notifier).postRating(
                                                                                              context, product.id.toString(), _rating!, _reviewController.text, ref);
                                                                                          Navigator.of(context).pop();
                                                                                        }
                                                                                      },
                                                                                      child: Text("Submit"),
                                                                                    ),
                                                                                  ],
                                                                                );
                                                                              },
                                                                            );
                                                                          },
                                                                          child: Text(
                                                                            "Leave us a Review",
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    SizedBox(height: 20),
                                                                    if (om.replaceProductStatus == true)
                                                                      Text(
                                                                        "Replaced Products/Paintings",
                                                                        style: TextStyle(fontSize: 20),
                                                                      ),
                                                                    if (om.replaceProductStatus == true)
                                                                      Column(
                                                                        mainAxisAlignment: MainAxisAlignment.start,
                                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                                        mainAxisSize: MainAxisSize.max,
                                                                        children: [
                                                                          ClipRRect(
                                                                            borderRadius: BorderRadius.circular(10),
                                                                            child: Image.network(
                                                                              ApiConfig.imageUrl + om.products![index].replaceProductId!.images!.first,
                                                                              width: 100,
                                                                              height: 150,
                                                                              fit: BoxFit.cover,
                                                                            ),
                                                                          ),
                                                                          if (om.products?[index].replaceProductId != null)
                                                                            Row(
                                                                              children: [
                                                                                Text(
                                                                                  "Product Name ",
                                                                                  maxLines: 2,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                                ),
                                                                                SizedBox(width: 5),
                                                                                Text(
                                                                                  ": ",
                                                                                  maxLines: 2,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                                ),
                                                                                SizedBox(width: 5),
                                                                                SizedBox(
                                                                                  width: 110,
                                                                                  child: Text(
                                                                                    om.products![index].replaceProductId!.title.toString(),
                                                                                    maxLines: 2,
                                                                                    overflow: TextOverflow.visible,
                                                                                    softWrap: true,
                                                                                    style: KCustomTextStyle.kBold(
                                                                                      context,
                                                                                      FontSize.kSmall14,
                                                                                      KConstantColors.primaryColor,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          SizedBox(height: 5),
                                                                          if (om.products?[index].replacePaintings?[index].paintingId!.paintingId != null)
                                                                            Row(
                                                                              children: [
                                                                                Text(
                                                                                  "Painting ID",
                                                                                  maxLines: 2,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                                ),
                                                                                SizedBox(width: 30),
                                                                                Text(
                                                                                  ": ",
                                                                                  maxLines: 2,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                                ),
                                                                                SizedBox(width: 5),
                                                                                Text(
                                                                                  om.products![index].replacePaintings![index].paintingId!.paintingId.toString(),
                                                                                  maxLines: 1,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(
                                                                                    context,
                                                                                    FontSize.kSmall14,
                                                                                    KConstantColors.primaryColor,
                                                                                  ),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Artist",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 64),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              Text(
                                                                                om.products![index].replaceProductId!.artist.toString(),
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.visible,
                                                                                softWrap: true,
                                                                                style: KCustomTextStyle.kBold(
                                                                                  context,
                                                                                  FontSize.kSmall14,
                                                                                  KConstantColors.primaryColor,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Category",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 42),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              SizedBox(
                                                                                width: 100,
                                                                                child: Text(
                                                                                  om.products![index].replaceProductId!.category['category_name'],
                                                                                  maxLines: 1,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(
                                                                                    context,
                                                                                    FontSize.kSmall14,
                                                                                    KConstantColors.primaryColor,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Rent ",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 67),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              Text(
                                                                                om.orderTotal.toString(),
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(
                                                                                  context,
                                                                                  FontSize.kSmall14,
                                                                                  KConstantColors.primaryColor,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Order Date ",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 27),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              Text(
                                                                                om.orderDate.toString().substring(0, 10),
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(
                                                                                  context,
                                                                                  FontSize.kSmall14,
                                                                                  KConstantColors.primaryColor,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Delivery Date ",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 10),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              Text(
                                                                                opm.bookingDate.toString().substring(0, 10),
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(
                                                                                  context,
                                                                                  FontSize.kSmall14,
                                                                                  KConstantColors.primaryColor,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 5),
                                                                          Row(
                                                                            children: [
                                                                              Text(
                                                                                "Return Date ",
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 19),
                                                                              Text(
                                                                                ": ",
                                                                                maxLines: 2,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                              ),
                                                                              SizedBox(width: 5),
                                                                              Text(
                                                                                opm.bookingEndDate.toString().substring(0, 10),
                                                                                maxLines: 1,
                                                                                overflow: TextOverflow.ellipsis,
                                                                                style: KCustomTextStyle.kBold(
                                                                                  context,
                                                                                  FontSize.kSmall14,
                                                                                  KConstantColors.primaryColor,
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                          SizedBox(height: 30),
                                                                          Row(
                                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                                            children: [
                                                                              Text(""),
                                                                              InkWell(
                                                                                onTap: () {
                                                                                  showDialog(
                                                                                    context: context,
                                                                                    builder: (BuildContext context) {
                                                                                      int? _rating;
                                                                                      return AlertDialog(
                                                                                        title: Center(child: Text("How Is Your Order?")),
                                                                                        content: Column(
                                                                                          mainAxisSize: MainAxisSize.min,
                                                                                          children: [
                                                                                            Text("Please take a moment to rate and review"),
                                                                                            SizedBox(height: 16),
                                                                                            RatingBar.builder(
                                                                                              minRating: 1,
                                                                                              direction: Axis.horizontal,
                                                                                              itemCount: 5,
                                                                                              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                                                                                              itemBuilder: (context, _) => Icon(
                                                                                                Icons.star,
                                                                                                color: Colors.orange,
                                                                                              ),
                                                                                              onRatingUpdate: (rating) {
                                                                                                _rating = rating.toInt();
                                                                                                print('Rating: $rating');
                                                                                              },
                                                                                            ),
                                                                                            SizedBox(height: 16),
                                                                                            TextFormField(
                                                                                              controller: _reviewController,
                                                                                              maxLines: 3,
                                                                                              decoration: InputDecoration(
                                                                                                hintText: "Type review...(Optional)",
                                                                                                border: OutlineInputBorder(),
                                                                                              ),
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                        actions: [
                                                                                          TextButton(
                                                                                            onPressed: () {
                                                                                              Navigator.of(context).pop();
                                                                                            },
                                                                                            child: Text("Cancel"),
                                                                                          ),
                                                                                          ElevatedButton(
                                                                                            onPressed: () {
                                                                                              if (_rating == null) {
                                                                                                Fluttertoast.showToast(
                                                                                                  msg: "Please provide a star rating before submitting!",
                                                                                                  toastLength: Toast.LENGTH_SHORT,
                                                                                                  gravity: ToastGravity.BOTTOM,
                                                                                                  backgroundColor: Colors.red,
                                                                                                  textColor: Colors.white,
                                                                                                  fontSize: 16.0,
                                                                                                  timeInSecForIosWeb: 3,
                                                                                                );
                                                                                              } else {
                                                                                                ref.read(ordersStateProvider.notifier).postRating(
                                                                                                    context, product.id.toString(), _rating!, _reviewController.text, ref);
                                                                                                Navigator.of(context).pop();
                                                                                              }
                                                                                            },
                                                                                            child: Text("Submit"),
                                                                                          ),
                                                                                        ],
                                                                                      );
                                                                                    },
                                                                                  );
                                                                                },
                                                                                child: Text(
                                                                                  "Leave us a Review",
                                                                                  maxLines: 1,
                                                                                  overflow: TextOverflow.ellipsis,
                                                                                  style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          if (item == null)
                                            SizedBox(
                                              height: 100,
                                              child: Center(child: Text("Orders not found")),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Card(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          elevation: 4,
                          color: item?.value == order ? KConstantColors.lightCardColor : Colors.white,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        Text(
                                          order.id.toString(),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      order.status.toString(),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black),
                                    ),
                                  ],
                                ),
                                Spacer(),
                                SizedBox(
                                  width: 200,
                                  height: 45,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: order.products!.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      ProductsModel item = order.products![index].productId!;
                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          ApiConfig.imageUrl + item.images!.first,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    Text(
                                      "Order date:   ",
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: KCustomTextStyle.kBold(context, FontSize.kSmall14, KConstantColors.blackColor),
                                    ),
                                    Text(
                                      formattedDate,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: KCustomTextStyle.kBold(context, FontSize.kSmall14, KConstantColors.blackColor),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
