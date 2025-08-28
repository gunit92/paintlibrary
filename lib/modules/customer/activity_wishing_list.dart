import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/wishlist_model.dart';
import 'package:paint_lib/core/data/repositories/customer_repository_impl.dart';
import 'package:paint_lib/provider/wishlist_provider.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';

import '../../router/admin_routes.dart';

class ActivityWishingList extends HookConsumerWidget {
  ActivityWishingList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(wishlistStateProvider.notifier).fetchWishlist(context,ref);
      return null;
    }, []);
    var wishlistProduct = ref.watch(wishlistStateProvider).wishlist;

    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              // HomeAppbar(),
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
                            child: Icon(Icons.favorite,size: 20,),
                          )),
                      SizedBox(width: 5,),
                      Text("My Wishlist ", maxLines: 1, style: KCustomTextStyle.kBold(context, FontSize.kNormal, Colors.black)),
                    ],
                  )),
              SizedBox(height: 10,),
              if (wishlistProduct != null)
                cartList(context, ref, wishlistProduct),

            ],
          ),
        ),
      ),
    );
  }

  cartList(BuildContext context, WidgetRef ref, List<WishListModel>? wishlist) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.65,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: wishlist!.length,
        itemBuilder: (BuildContext context, int index) {
          ProductsModel product = wishlist[index].productId;
          return SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 122,
            child: InkWell(
              // Add InkWell to make the entire card clickable
              onTap: () {
                // Navigate to the painting details page
                context.pushNamed(
                  AppRouteAdmin.paintingDetails.name,
                  extra: product.id, // Pass the product data to the details page
                );
              },
              child: Card(
                margin: EdgeInsets.symmetric(vertical: 8),
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          ApiConfig.imageUrl + product.images!.first,
                          width: 80,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              product.title.toString(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kBold(
                                  context, FontSize.kSmall14, Colors.black),
                            ),
                            Text(
                              "${product.paintingType.toString()}/${product.size.toString()}/${product.frameType.toString()}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kSemiBold(
                                  context, FontSize.kReguler, Colors.black),
                            ),
                            Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "₹ " + product.totalPrice.toString(),
                                  style: KCustomTextStyle.kBold(context,
                                      FontSize.kSmall14, KConstantColors.primaryColor),
                                ),
                                InkWell(
                                  onTap: () {
                                    ref
                                        .read(wishlistStateProvider.notifier)
                                        .removeWishlist(context, ref, product.id!);
                                  },
                                  child: Card(
                                    color: KConstantColors.primaryColor,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Icon(Icons.delete, size: 14),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }}
