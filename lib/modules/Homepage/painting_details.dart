import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/core/data/models/availability_model.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/core/data/models/review_model.dart';
import 'package:paint_lib/core/data/models/wrapper/response_product_availability.dart';
import 'package:paint_lib/modules/Homepage/components/Banner/banner_bottom.dart';
import 'package:paint_lib/modules/auth/customer/activity_customer_login.dart';
import 'package:paint_lib/provider/auth_provider.dart';
import 'package:paint_lib/provider/cart_provider.dart';
import 'package:paint_lib/provider/orders_provider.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/provider/subscription_provider.dart';
import 'package:paint_lib/provider/wishlist_provider.dart';
import 'package:paint_lib/router/customer_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'HomeAppbar.dart';

import 'dart:async';

class PaintingDetails extends HookConsumerWidget {
  String paintingId;

  PaintingDetails({required this.paintingId,super.key});

  String _getReturnDateRange(AvailabilityModel selectedMonth, int rentalPeriod) {
    // Start date is always the 1st of the selected month
    DateTime startDate = DateTime(selectedMonth.year, selectedMonth.month, 1);

    // Calculate the end date by adding the rental period in months
    DateTime endDate = DateTime(
      startDate.year,
      startDate.month + rentalPeriod, // Dart's DateTime automatically adjusts for year overflow
      1,
    ).subtract(Duration(days: 1)); // Move to the last day of the rental period

    // Return the correct date format
    return '${endDate.day}-${DateFormat('MMM').format(endDate)}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    useEffect(() {
      ref.read(productStateProvider.notifier).fetchProductsById(context,ref,paintingId);
      ref.read(productStateProvider.notifier).getReviews(context,paintingId);
      if(ref.read(authStateProvider.notifier).isAuthenticated)
      ref.read(subscriptionStateProvider.notifier).fetchMyPlan(context,ref);
      return null;
    }, []);
    var productAvailability=ref.watch(productStateProvider).productAvailability;

    return
      WillPopScope(
          onWillPop: () async {
            if (ResponsiveBreakpoints.of(context).isMobile) {
              context.pop(); // 👈 Correct: goes back to previous page in stack
              return false;
            }
            return true;
          },

          child:  Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: HomeAppbar(0)),
            if(productAvailability!=null)
            SliverToBoxAdapter(child: paintingDetails(context, ref,productAvailability)),

            if(productAvailability==null)
            SliverToBoxAdapter(child: Center(
              child: SizedBox(
                height: 70,
                  width: 70,
                  child: CircularProgressIndicator()),
            )),

            SliverToBoxAdapter(
              child: Column(
                children: [
                  // While loading use 👇
                  // const BannerMSkelton(),
                  BannerBottom(
                    title: "Black \nfriday",
                    subtitle: "50% Off",
                    bottomText: "Collection".toUpperCase(),
                    press: () {
                      Navigator.pushNamed(context, "onSaleScreenRoute");
                    },
                  ),
                  const SizedBox(height: 16 / 4),
                  // We have 4 banner styles, all in the pro version
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget paintingDetails(BuildContext context, WidgetRef ref, ProductAvailability product) {
    // Create a ValueNotifier to hold the current painting index
    ValueNotifier<int> paintingIndex = useState<int>(0);
    ProductsModel productModel=product.product;
    List<AvailabilityModel> productAvailability=product.availabilityByMonth;
    ValueNotifier<bool> isAddedInWishlist=useState<bool>(product.isAddedInWishlist??false);
    CategoryModel category=CategoryModel.fromJson(productModel.category);
    var reviews=ref.watch(productStateProvider).reviews;

    if(productModel.images!.length>1) {
      // Use a Timer to change the painting index every 2 seconds
      useEffect(() {
        Timer? timer = Timer.periodic(Duration(seconds: 3), (Timer timer) {
          // Update the painting index
          paintingIndex.value =
              (paintingIndex.value + 1) % productModel.images!.length;
        });

        // Clean up the timer when the widget is disposed
        return () => timer.cancel();
      }, []);
    }
    ValueNotifier<AvailabilityModel?> selectedMonth = useState<AvailabilityModel?>(null);
    ValueNotifier<int?> rentalPeriod = useState<int?>(1);
    int totalMonth=10;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: ResponsiveRowColumn(
        
        layout: ResponsiveBreakpoints.of(context).isDesktop?ResponsiveRowColumnType.ROW:ResponsiveRowColumnType.COLUMN,
        children: [
          ResponsiveRowColumnItem(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                  decoration: BoxDecoration(
                    color: KConstantColors.grey.withOpacity(0.2),
                    // border: Border.all(
                    //     color: KConstantColors.blackColor,width:2
                    // )
                  ),
                  child: AnimatedSwitcher(
                    duration:
                        Duration(milliseconds: 500), // Duration of the animation
                    child: Image.network(
                      ApiConfig.imageUrl+productModel.images![paintingIndex.value],
                      key: ValueKey<int>(
                          paintingIndex.value), // Unique key for each image
                      height: MediaQuery.of(context).size.width * 0.50,
                      width:ResponsiveBreakpoints.of(context).isDesktop? MediaQuery.of(context).size.width * 0.50:MediaQuery.of(context).size.width * 0.9,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(
                  width:ResponsiveBreakpoints.of(context).isDesktop? MediaQuery.of(context).size.width * 0.55:MediaQuery.of(context).size.width * 0.9,
                  height: ResponsiveBreakpoints.of(context).isDesktop? MediaQuery.of(context).size.width * 0.08:MediaQuery.of(context).size.width * 0.2,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    scrollDirection: Axis.horizontal,
                    itemCount: productModel.images!.length,
                    itemBuilder: (context, index) => Padding(
                      padding: EdgeInsets.only(
                        left: index == 0 ? 0 : 12,
                        right: index == productModel.images!.length - 1 ? 12 : 0,
                      ),
                      child: InkWell(
                        onTap: () {
                          paintingIndex.value = index; // Update index on tap
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: KConstantColors.primaryColor,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: KConstantColors.primaryColor,
                              width: paintingIndex.value == index ? 5 : 0,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                             ApiConfig.imageUrl+productModel.images![index],
                              height: ResponsiveBreakpoints.of(context).isDesktop?MediaQuery.of(context).size.width * 0.1:MediaQuery.of(context).size.width * 0.2,
                              width:  ResponsiveBreakpoints.of(context).isDesktop?MediaQuery.of(context).size.width * 0.1:MediaQuery.of(context).size.width * 0.2,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                if(ResponsiveBreakpoints.of(context).isDesktop)
                Text("",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: KCustomTextStyle.kBold(
                        context, FontSize.kXLarge, KConstantColors.blackColor)),
                if(ResponsiveBreakpoints.of(context).isDesktop)
                  SizedBox(
                  height: 8,
                ),
                // if(ResponsiveBreakpoints.of(context).isDesktop)
                //   SizedBox(
                //   width:ResponsiveBreakpoints.of(context).isDesktop?  MediaQuery.of(context).size.width * 0.55: MediaQuery.of(context).size.width * 0.9,
                //   child: Text(
                //     productModel.description!,
                //     style: KCustomTextStyle.kMedium(context, FontSize.kReguler,
                //         KConstantColors.textFieldTextColor),
                //     textAlign: TextAlign.justify,
                //   ),
                // ),
              ],
            ),
          ),
          ResponsiveRowColumnItem(
            child: SizedBox(
              width: 20,
            ),
          ),
          ResponsiveRowColumnItem(
            child: Container(
              width: ResponsiveBreakpoints.of(context).isDesktop? MediaQuery.of(context).size.width * 0.4:MediaQuery.of(context).size.width * 0.9,
              height: ResponsiveBreakpoints.of(context).isDesktop? MediaQuery.of(context).size.width * 0.7:800,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(productModel.title!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: KCustomTextStyle.kBold(
                                context, FontSize.header, Colors.black)),
                      ),
                      IconButton(onPressed: (){
                        final auth = ref.read(authStateProvider);
                        Map<String, dynamic> _data = {
                          "userId": auth.userId,
                          "productId": productModel.id,
                        };
                        if(auth.isAuthenticated) {
                              if (isAddedInWishlist.value) {
                                isAddedInWishlist.value = false;
                                ref
                                    .read(wishlistStateProvider.notifier)
                                    .removeWishlist(context, ref,
                                        productModel.id.toString());
                              } else {
                                isAddedInWishlist.value = true;
                                ref
                                    .read(wishlistStateProvider.notifier)
                                    .addWishlist(context, _data);
                              }
                            }else{
                          Fluttertoast.showToast(msg: "Log in now to add this to your wishlist",timeInSecForIosWeb: 3);
                        }
                          }, icon: Icon(isAddedInWishlist.value?Icons.favorite:Icons.favorite_outline,size: 24,color:isAddedInWishlist.value?KConstantColors.darkRedColor:Colors.black ,))
                    ],
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  ResponsiveBreakpoints.of(context).isDesktop ? SizedBox() : ElevatedButton(
                      onPressed: (){
                        final authState = ref.watch(authStateProvider);
                        String userId=authState.userId??'';

                        ref.read(productStateProvider.notifier).notifyMe(context, ref, userId, productModel.id.toString());

                        Navigator.pop(context);
                      },
                      child: Text("Notify Me")
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("₹ ${productModel.totalPrice}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: KCustomTextStyle.kSemiBold(
                              context, FontSize.kNormal, Colors.black)),
              InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        alignment: Alignment.centerRight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        title: Text(
                          "Reviews from our customers",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: KConstantColors.blackColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        content: Container(
                          width: 350,
                          child: reviews != null && reviews.isNotEmpty
                              ? ListView.builder(
                            shrinkWrap: true,
                            itemCount: reviews.length,
                            itemBuilder: (BuildContext context, int index) {
                              ReviewModel item = reviews[index];
                              return Container(
                                margin: EdgeInsets.symmetric(vertical: 8),
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      blurRadius: 5,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 40,
                                          height: 40,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: KConstantColors.primaryColor,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Icon(
                                            Icons.person_2_outlined,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        Text(
                                          "${item.customerId.firstName} ${item.customerId.lastName}",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    RatingBarIndicator(
                                      rating: item.rating.toDouble(),
                                      itemCount: 5,
                                      itemSize: 20,
                                      itemBuilder: (BuildContext context, int index) {
                                        return Icon(
                                          Icons.star,
                                          color: Colors.orange,
                                        );
                                      },
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      item.review.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          )
                              : Center(
                            child: Text(
                              "No reviews found yet",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
                child: RatingBarIndicator(
                  rating: double.parse(product.averageRating.toString()),
                  itemCount: 5,
                  itemBuilder: (BuildContext context, int index) {
                    return Icon(
                      Icons.star,
                      color: Colors.orange,
                    );
                  },
                ),
              ),
              ],
                  ),
                  SizedBox(
                    height: 6,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text("Category: ",
                              maxLines: 1,
                              style: KCustomTextStyle.kBold(context,
                                  FontSize.kXLarge, KConstantColors.blackColor)),
                          Text(category.categoryName.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: KCustomTextStyle.kSemiBold(
                                  context, FontSize.kSmall14, Colors.black)),
                        ],
                      ),
                      Row(
                        children: [
                          Text("Size: ",
                              style: KCustomTextStyle.kBold(context,
                                  FontSize.kXLarge, KConstantColors.blackColor)),
                          Container(
                            padding:
                                EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                                color: KConstantColors.lightPrimaryColor),
                            child: Text(productModel.size!,
                                style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kXLarge,
                                    KConstantColors.blackColor)),
                          ),
                        ],
                      ),
                      ResponsiveBreakpoints.of(context).isDesktop ? ElevatedButton(
                          onPressed: (){
                            final authState = ref.watch(authStateProvider);
                            String userId=authState.userId??'';

                            ref.read(productStateProvider.notifier).notifyMe(context, ref, userId, productModel.id.toString());

                            Navigator.pop(context);
                          },
                          child: Text("Notify Me")
                      ) : SizedBox(),
                    ],
                  ),
                  SizedBox(
                    height: 9,
                  ),
                  Divider(
                    height: 2,
                    color: KConstantColors.primaryColor,
                  ),
                  SizedBox(
                    height: 9,
                  ),
                  Container(
                    height: ResponsiveBreakpoints.of(context).isDesktop? 180:230,
                    child: GridView.count(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      childAspectRatio: ResponsiveBreakpoints.of(context).isDesktop? 5.5:10,
                      mainAxisSpacing: 10.0,
                      crossAxisSpacing: 60,
                      crossAxisCount: ResponsiveBreakpoints.of(context).isDesktop? 2:1,
                      children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text("Artist Name",
                                maxLines: 1,
                                style: KCustomTextStyle.kBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 3),
                            padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: KConstantColors.lightPrimaryColor),
                            ),
                            child: Text(productModel.artist!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: KCustomTextStyle.kSemiBold(
                                    context, FontSize.kSmall14, Colors.black)),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text("Origin",
                                style: KCustomTextStyle.kBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 3),
                            padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: KConstantColors.lightPrimaryColor),
                            ),
                            child: Text(productModel.sourceCountry!,
                                style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kXLarge,
                                    KConstantColors.blackColor)),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text("Painting Type",
                                style: KCustomTextStyle.kBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 3),
                            padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: KConstantColors.lightPrimaryColor),
                            ),
                            child: Text(productModel.paintingType!,
                                style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text("Frame Type",
                                style: KCustomTextStyle.kBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 3),
                            padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: KConstantColors.lightPrimaryColor),
                            ),
                            child: Text(productModel.frameType!,
                                style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: Text("Canvas Type",
                                style: KCustomTextStyle.kBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                          SizedBox(
                            width: 8,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 3),
                            padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: KConstantColors.lightPrimaryColor),
                            ),
                            child: Text(productModel.canvaType!,
                                style: KCustomTextStyle.kSemiBold(
                                    context,
                                    FontSize.kSmall14,
                                    KConstantColors.blackColor)),
                          ),
                        ],
                      ),
                    ],),
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //
                  //   ],
                  // ),
                  // // SizedBox(height: 20,),
                  // //
                  // // Divider(
                  // //   height: 2,
                  // //   color: KConstantColors.primaryColor,
                  // // ),
                  // SizedBox(
                  //   height: 8,
                  // ),
                  //
                  // // Text(
                  // //     "Painting Details ",
                  // //     maxLines: 1,
                  // //     overflow: TextOverflow.ellipsis,
                  // //     style: KCustomTextStyle.kBold(context, FontSize.kXLarge,KConstantColors.blackColor)
                  // // ),
                  // // SizedBox(height: 16,),
                  //
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //
                  //   ],
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width:ResponsiveBreakpoints.of(context).isDesktop?  250:180,
                        child: Text("Select Delivery Month",
                            style: KCustomTextStyle.kBold(context,
                                FontSize.kSmall14, KConstantColors.blackColor)),
                      ),
                      SizedBox(width: 10,),
                      SizedBox(
                        width: ResponsiveBreakpoints.of(context).isDesktop? 200:180,
                        child: Text("Select Rental Period",
                            style: KCustomTextStyle.kBold(context,
                                FontSize.kSmall14, KConstantColors.blackColor)),
                      ),
                    ],
                  ),
                  SizedBox(height: 8,),
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          width: 250,
                          decoration: BoxDecoration(
                              color: KConstantColors.depthWiteColor,
                              borderRadius: BorderRadius.circular(8)
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<AvailabilityModel>(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              hint: Text("Select Month",
                                  style:
                                  TextStyle(color: KConstantColors.blackColor)),
                              value: selectedMonth.value,
                              isExpanded:
                              true, // makes the dropdown fill the available width
                              items: List.generate(productAvailability.length, (index) {
                                return DropdownMenuItem(
                                  value: productAvailability[index],
                                  child: Text(productAvailability[index].month_name.toString()),
                                );
                              }),
                              onChanged: (value) {
                                selectedMonth.value = value!;
                              },
                              focusColor: Colors.white,
                              style: TextStyle(color: Colors.black),
                              dropdownColor: Colors
                                  .white, // set the background color of the dropdown
                              iconEnabledColor: Colors.black, // icon color
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10,),
                      Flexible(
                        child: Container(
                          width: 250,
                          decoration: BoxDecoration(
                            color: KConstantColors.depthWiteColor,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 1,
                                blurRadius: 5,
                                offset: Offset(0, 2), // Shadow position
                              ),
                            ],
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              borderRadius: BorderRadius.all(Radius.circular(8)),
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              hint: Text(
                                rentalPeriod.value != null
                                    ? "Rental Period: ${rentalPeriod.value} month(s)"
                                    : "Select Rental Period",
                                style: TextStyle(color: KConstantColors.blackColor),
                              ),
                              value: rentalPeriod.value,
                              isExpanded: true,
                              items: List.generate(totalMonth, (index) {
                                return DropdownMenuItem(
                                  value: index + 1, // Rental period starts from 1
                                  child: Text("${index + 1} month(s)"),
                                );
                              }),
                              onChanged: (value) {
                                rentalPeriod.value = value!;
                              },
                              focusColor: Colors.white,
                              style: TextStyle(color: Colors.black),
                              dropdownColor: Colors.white, // Set the background color of the dropdown
                              icon: Icon(
                                Icons.arrow_drop_down, // Dropdown indicator
                                color: Colors.black,
                              ),
                              iconEnabledColor: Colors.black, // Icon color
                            ),
                          ),
                        ),
                      )

                    ],
                  ),
            
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Container(
                  //         decoration: BoxDecoration(
                  //           color: KConstantColors.depthWiteColor,
                  //           borderRadius: BorderRadius.circular(8)
                  //         ),
                  //         child: DropdownButtonHideUnderline(
                  //           child: DropdownButton<int>(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             padding: EdgeInsets.symmetric(horizontal: 10),
                  //             hint: Text("Select Month",
                  //                 style:
                  //                     TextStyle(color: KConstantColors.blackColor)),
                  //             value: selectedMonth.value,
                  //             isExpanded:
                  //                 true, // makes the dropdown fill the available width
                  //             items: List.generate(12, (index) {
                  //               return DropdownMenuItem(
                  //                 value: index + 1,
                  //                 child: Text(months[index]),
                  //               );
                  //             }),
                  //             onChanged: (value) {
                  //               selectedMonth.value = value!;
                  //             },
                  //             focusColor: Colors.white,
                  //             style: TextStyle(color: Colors.black),
                  //             dropdownColor: Colors
                  //                 .white, // set the background color of the dropdown
                  //             iconEnabledColor: Colors.black, // icon color
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     SizedBox(width: 16), // Add space between the dropdowns
                  //     Expanded(
                  //       child: Container(
                  //         decoration: BoxDecoration(
                  //             color: KConstantColors.depthWiteColor,
                  //             borderRadius: BorderRadius.circular(8)
                  //         ),
                  //         child: DropdownButtonHideUnderline(
                  //           child: DropdownButton<int>(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             padding: EdgeInsets.symmetric(horizontal: 10),
                  //             hint: Text(
                  //               "Select Year",
                  //               style: TextStyle(color: KConstantColors.blackColor),
                  //             ),
                  //             value: selectedYear.value,
                  //             isExpanded:
                  //                 true, // makes the dropdown fill the available width
                  //             items: List.generate(2, (index) {
                  //               int year = DateTime.now().year + index;
                  //               return DropdownMenuItem(
                  //                 value: year,
                  //                 child: Text("$year"),
                  //               );
                  //             }),
                  //             onChanged: (value) {
                  //               selectedYear.value = value!;
                  //             },
                  //             focusColor: Colors.white,
                  //             style: TextStyle(color: Colors.black),
                  //             dropdownColor: Colors
                  //                 .white, // set the background color of the dropdown
                  //             iconEnabledColor: Colors.black, // icon color
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     SizedBox(width: 16),
                  //     Expanded(
                  //       child: Container(
                  //         decoration: BoxDecoration(
                  //             color: KConstantColors.depthWiteColor,
                  //             borderRadius: BorderRadius.circular(8)
                  //         ),
                  //         child: DropdownButtonHideUnderline(
                  //           child: DropdownButton<int>(
                  //             borderRadius: BorderRadius.all(Radius.circular(8)),
                  //             padding: EdgeInsets.symmetric(horizontal: 10),
                  //             hint: Text(
                  //               "Select Quantity",
                  //               style: TextStyle(color: KConstantColors.blackColor),
                  //             ),
                  //             value: selectedQty.value,
                  //             isExpanded:
                  //                 true, // makes the dropdown fill the available width
                  //             items: List.generate(totalQuantity, (index) {
                  //               int qty =index+1;
                  //               return DropdownMenuItem(
                  //                 value: qty,
                  //                 child: Text("$qty"),
                  //               );
                  //             }),
                  //             onChanged: (value) {
                  //               selectedQty.value = value!;
                  //             },
                  //             focusColor: Colors.white,
                  //             style: TextStyle(color: Colors.black),
                  //             dropdownColor: Colors
                  //                 .white, // set the background color of the dropdown
                  //             iconEnabledColor: Colors.black, // icon color
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  SizedBox(
                    height: 30,
                  ),
            
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: KConstantColors.grey.withOpacity(0.7),
                        width: 1
                      ),
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Text("Do note that the below timeline is an estimate and the actual delivery date could vary. ",
                        style: KCustomTextStyle.kRegular(context,
                            FontSize.kReguler, KConstantColors.blackColor)),
                  ),
                  SizedBox(
                    height: 20,
                  ),
            
                  Row(
                    children: [
                      Card.filled(
                        elevation: 8,
                          shape: CircleBorder(),
                          color: KConstantColors.primaryColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.shopping_cart,),
                          )),
                      Expanded(
                        child: Divider(
                          height: 2,
                          color: KConstantColors.primaryColor,
                        ),
                      ),
                      Card.filled(
                          elevation: 8,
                          shape: CircleBorder(),
                          color: KConstantColors.primaryColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.local_shipping,),
                          )),
                      Expanded(
                        child: Divider(
                          height: 2,
                          color: KConstantColors.primaryColor,
                        ),
                      ),
                      Card.filled(
                          elevation: 8,
                          shape: CircleBorder(),
                          color: KConstantColors.primaryColor,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(Icons.keyboard_return,),
                          )),
                    ],
                  ),
                  SizedBox(height: 6,),
                  if(selectedMonth.value!=null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text(DateFormat('MMM d').format(DateTime.now()),
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kSmall14, KConstantColors.blackColor)),
                              SizedBox(height: 4),
                              Text("Ordered",
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kReguler, KConstantColors.greyColor)),
                            ],
                          ),
                          Column(
                            children: [
                              Text('1-6 ${selectedMonth.value!.month_name}',
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kSmall14, KConstantColors.blackColor)),
                              SizedBox(height: 4),
                              Text("Shipped",
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kReguler, KConstantColors.greyColor)),
                            ],
                          ),
                          Column(
                            children: [
                              Text(_getReturnDateRange(selectedMonth.value!, rentalPeriod.value!),
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kSmall14, KConstantColors.blackColor)),
                              SizedBox(height: 4),
                              Text("Return",
                                  style: KCustomTextStyle.kBold(
                                      context, FontSize.kReguler, KConstantColors.greyColor)),
                            ],
                          )
                        ],
                      ),
                    ),
                  SizedBox(
                    height: ResponsiveBreakpoints.of(context).isDesktop?60:20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: (){
                            final auth = ref.read(authStateProvider);
                            if (auth.isAuthenticated && auth.userType == "customer") {
                              if (selectedMonth.value != null) {
                                var myPlanAsyncValue = ref.watch(subscriptionStateProvider).myPlans;
                                if (myPlanAsyncValue != null) {
                                  DateTime desiredDate = DateTime(
                                      selectedMonth.value!.year,
                                      selectedMonth.value!.month, 1);
                                  String bookingDate = DateFormat('yyyy-MM-dd').format(desiredDate);
                                  ref.read(ordersStateProvider.notifier).getSingleOrderDetails(
                                      context, auth.userId.toString(), productModel.id.toString(), "1", (rentalPeriod.value!).toString(), bookingDate);
                                } else if (myPlanAsyncValue == null) {
                                  Fluttertoast.showToast(msg: "You have insufficient Balance to book this painting");
                                }
                              } else {
                                Fluttertoast.showToast(msg: 'Please select delivery month');
                              }
                            } else if (auth.isAuthenticated && auth.userType != "customer") {
                              Fluttertoast.showToast(msg: 'Please login as a customer before proceed');
                            } else {
                              Fluttertoast.showToast(msg: 'Please login before proceed');
                              if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      insetPadding: EdgeInsets.zero,
                                      alignment: Alignment.centerRight,
                                      content: SizedBox(
                                          width: ResponsiveBreakpoints.of(context).isDesktop ? 400 : 200,
                                          child: ActivityCustomerLogin()),
                                    );
                                  },
                                );
                              } else {
                                context.pushNamed(AppRouteCustomer.customerLogin.name);
                              }
                            }
                        },
                        child: Container(
                          width: ResponsiveBreakpoints.of(context).isDesktop? 240:150,
                            height: 40,
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            alignment: Alignment.center,
                            decoration:
                                BoxDecoration(
                                    color: KConstantColors.primaryColor,
                                  borderRadius: BorderRadius.circular(100),
                                  boxShadow: [
                                    BoxShadow(
                                      color: KConstantColors.darkPrimaryColor,
                                      spreadRadius: 1.0,
                                      offset: Offset(0,2)
                                    )
                                  ]
                                ),
                            child: Text('Book Now',style: TextStyle(fontWeight: FontWeight.w600),)),
                      ),
                      InkWell(
                        onTap: (){
                          final auth= ref.read(authStateProvider);
                          if(auth.isAuthenticated && auth.userType=="customer"){

                            if(selectedMonth.value!=null){
                              String date=DateTime.now().month==12?"${DateTime.now().add(Duration(days: 31))}-${selectedMonth.value!.month}-01":"${DateTime.now().year}-${selectedMonth.value!.month}-01";

                              Map<String,dynamic> _data={
                                "userId":auth.userId,
                                "productId":productModel.id,
                                "quantity":1,
                                "rentalPeriod":rentalPeriod.value,
                                "bookingDate":date.split(" ").first
                              };
                              print(_data.toString());
                              ref.read(cartStateProvider.notifier).addCart(context,_data);
                            }
                            else{
                              Fluttertoast.showToast(msg: 'Please select delivery month');
                            }
                          }
                          else if(auth.isAuthenticated && auth.userType!="customer"){
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   SnackBar(
                            //     content: Text('Please login as a customer before proceed'),
                            //     backgroundColor: KConstantColors.primaryColor,
                            //   ),
                            // );
                            Fluttertoast.showToast(msg: 'Please login as a customer before proceed');
                          }
                          else{
                            Fluttertoast.showToast(msg: 'Please login before proceed');
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //   SnackBar(
                            //     content: Text('Please login before proceed'),
                            //     backgroundColor: KConstantColors.primaryColor,
                            //   ),
                            // );
                            if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    insetPadding: EdgeInsets.zero,
                                    alignment: Alignment.centerRight,
                                    content: SizedBox(width: 400, child: ActivityCustomerLogin()),
                                  );
                                },
                              );
                            } else {
                              context.pushNamed(AppRouteCustomer.customerLogin.name);
                            }
                          }
                          },
                        child: Container(
                            width: ResponsiveBreakpoints.of(context).isDesktop? 240:150,
                            height: 40,
                            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
                            alignment: Alignment.center,
                            decoration:
                            BoxDecoration(
                                color: KConstantColors.depthWiteColor,
                                borderRadius: BorderRadius.circular(100),
                                boxShadow: [
                                  BoxShadow(
                                      color: KConstantColors.textGrey,
                                      spreadRadius: 1.0,
                                      offset: Offset(0,2)
                                  )
                                ]
                            ),
                            child: Text('Add to cart',style: TextStyle(fontWeight: FontWeight.w600))),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
