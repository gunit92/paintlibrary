import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/wrapper/orders_details_model.dart';
import 'package:paint_lib/modules/Homepage/HomeAppbar.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';

class OrderDetails extends HookConsumerWidget {
  OrderDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   List<OrdersDetailsModel>? orders= ref.watch(ordersStateProvider).ordersDetails;
   // print(orders?.first.rentalMonths);
    return Scaffold(
      body: Container(
        child: Column(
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
                      child: Icon(Icons.shopping_bag,size: 20,),
                    )),
                SizedBox(width: 5,),
                Text("Order Details", maxLines: 1, style: KCustomTextStyle.kBold(context, FontSize.kNormal, Colors.black)),
              ],
            )),
            SizedBox(height: 10,),
            if(orders!=null)
               Expanded(
              child: ListView.builder(
                itemCount: 1,
                itemBuilder: (BuildContext context, int index) {
                  var product=orders[index].product!;
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 122,
                    child: Card(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      elevation: 5,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if(product.images!=null)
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
                                  Spacer(),
                                  Text("Rental Months:",style:KCustomTextStyle.kBold(
                                      context, FontSize.kReguler, Colors.black)),
                                  ...orders[index].rentalMonths!.map((month){
                                    return Text(month.toString(),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: KCustomTextStyle.kSemiBold(
                                            context, FontSize.kReguler, Colors.black));
                                  }).toList(),
                                  // Text("₹ "+orders[index].pricePerMonth.toString(), style: KCustomTextStyle.kBold(context, FontSize.kSmall14, KConstantColors.primaryColor)),
                                  SizedBox(height: 5,),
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
            ),
            if(orders!=null)
              Card(
                elevation: 4,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
                      child: Row(
                        children: [
                          Text("Deliver To : ",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kBold(context,
                                  FontSize.kSmall14, Colors.black)),
                          Flexible(
                            child: Text(
                                orders.first.address.toString(),
                                style: KCustomTextStyle.kSemiBold(context,
                                    FontSize.kReguler, Colors.black)),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0,vertical: 10),
                      child: Row(
                        children: [
                          Text(
                              "Total Price:  ",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kBold(context,
                                  FontSize.kSmall14, Colors.black)),
                          Text("₹ "+ "${orders.first.totalPrice}",
                              style: KCustomTextStyle.kBold(context,
                                  FontSize.kSmall14, Colors.green)),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        var auth=ref.read(authStateProvider);
                        ref.read(ordersStateProvider.notifier).placeSingleOrder(context,auth.userId.toString(),orders.first.product!.id.toString(),"1",orders.first.rentalPeriod.toString(),orders.first.bookingDate.toString());
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
                        decoration: BoxDecoration(
                            color: KConstantColors.primaryColor,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10)
                            )
                        ),
                        child: Text("Proceed to Buy ",textAlign: TextAlign.center, maxLines: 1, style: KCustomTextStyle.kBold(context, FontSize.kSmall14, Colors.black)),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
