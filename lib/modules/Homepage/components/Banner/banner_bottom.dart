import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/modules/Homepage/components/network_image_with_loader.dart';
import 'package:paint_lib/provider/category_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/router/delivery_routes.dart';
import 'package:paint_lib/router/franchise_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'package:paint_lib/utils/constants/custom_assets.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:url_launcher/url_launcher.dart';

class BannerBottom extends HookConsumerWidget{
  const BannerBottom({
    super.key,
    this.image =
        "https://m.media-amazon.com/images/I/7141xi2DrKL._AC_UF1000,1000_QL80_.jpg",
    required this.title,
    required this.press,
    this.subtitle,
    this.bottomText,
  });
  final String? image;
  final String title;
  final String? subtitle, bottomText;

  final VoidCallback press;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AspectRatio(
      aspectRatio: 2.2,
      child: GestureDetector(
        onTap: press,
        child: Stack(
          children: [
            NetworkImageWithLoader(this.image.toString(), radius: 5),
            Positioned.fill(
           child:  Container(color: Colors.black87),
            ),
            Column(
              children: [
                if(ResponsiveBreakpoints.of(context).isDesktop)
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 480,

                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(width: 10),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image.asset(
                            //   CustomAsset.Logo,
                            //   width: 150,
                            //   height: 100,
                            // ),
                            const SizedBox(height: 90),
                            Text(
                              'Give life to your walls!',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Flexible(
                              child: Text(
                                "Buy paintings online! India's largest collection of painting wall art prints, paintings for home, office and more. Over 4.5+ lakh artworks, 5000+ artists, and 70+ categories to pick from.",
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  height: 2,
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 30,
                            ),
                            Row(
                              children: [
                                Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: KConstantColors.primaryColor,
                                        borderRadius: BorderRadius.circular(100)),
                                    child: Icon(
                                      Icons.pin_drop_rounded,
                                      color: KConstantColors.whiteColor,
                                    )),
                                SizedBox(
                                  width: 5,
                                ),
                                Flexible(
                                  child: Text(
                                    'Mumbai Bangalore Highway, Behind Hotel Kshitij, Pune Maharashtra, India 411045',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: KConstantColors.primaryColor,
                                        borderRadius: BorderRadius.circular(100)),
                                    child: Icon(
                                      Icons.email,
                                      color: KConstantColors.whiteColor,
                                    )),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  'info@paintlib.in',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Container(
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                        color: KConstantColors.primaryColor,
                                        borderRadius: BorderRadius.circular(100)),
                                    child: Icon(
                                      Icons.call,
                                      color: KConstantColors.whiteColor,
                                    )),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  '+91 9540087100',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    height: 1,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 80,
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.15,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 80),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16 / 2, vertical: 16 / 8),
                              color: Colors.white,
                              child: Text(
                                "Popular Categories",
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            SizedBox(height: 5,),
                            buildCategories(context, ref),
                            // const SizedBox(height: 22),
                            // Text(
                            //   'Abstract',
                            //   style: const TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //     color: Colors.white,
                            //     height: 1,
                            //   ),
                            // ),
                            // const SizedBox(height: 20),
                            // Text(
                            //   'Animals',
                            //   style: const TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //     color: Colors.white,
                            //     height: 1,
                            //   ),
                            // ),
                            // const SizedBox(height: 20),
                            // Text(
                            //   'Landscape',
                            //   style: const TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //     color: Colors.white,
                            //     height: 1,
                            //   ),
                            // ),
                            // const SizedBox(height: 20),
                            // Text(
                            //   'Coastal',
                            //   style: const TextStyle(
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //     color: Colors.white,
                            //     height: 1,
                            //   ),
                            // ),
                            // const SizedBox(height: 20),
                            // Text(
                            //   'Floral',
                            //   style: const TextStyle(
                            //     color: Colors.white,
                            //     fontSize: 14,
                            //     fontWeight: FontWeight.bold,
                            //   ),
                            // )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 40,
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 80),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16 / 2, vertical: 16 / 8),
                              color: Colors.white,
                              child: Text(
                                "Make money with us",
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            InkWell(
                              onTap: (){
                                if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                                  // showDialog(
                                  //   context: context,
                                  //   builder: (BuildContext context) {
                                  //     return AlertDialog(
                                  //       insetPadding: EdgeInsets.zero,
                                  //       alignment: Alignment.centerRight,
                                  //       content: SizedBox(width: 400, child: ActivityFranchiseLogin()),
                                  //     );
                                  //   },
                                  // );
                                  context.goNamed(AppRouteFranchise.franchiseLogin.name);
                                } else {
                                  context.goNamed(AppRouteFranchise.franchiseLogin.name);
                                }
                                },
                              child: Text(
                                'Become a Franchise',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            InkWell(
                              onTap: (){
                                if (ResponsiveBreakpoints.of(context).equals(DESKTOP)) {
                                  // showDialog(
                                  //   context: context,
                                  //   builder: (BuildContext context) {
                                  //     return AlertDialog(
                                  //       insetPadding: EdgeInsets.zero,
                                  //       alignment: Alignment.centerRight,
                                  //       content: SizedBox(width: 400, child: ActivityDeliveryLogin()),
                                  //     );
                                  //   },
                                  // );
                                  context.pushNamed(AppRouteDelivery.deliveryLogin.name);
                                } else {
                                  context.pushNamed(AppRouteDelivery.deliveryLogin.name);
                                }
                              },
                              child: Text(
                                'Become a Delivery Partner',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 40,
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.15,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 80),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16 / 2, vertical: 16 / 8),
                              color: Colors.white,
                              child: Text(
                                "Social Links",
                                style: const TextStyle(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                           Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                              Image.asset(CustomAsset.facebook,width: 30,height: 30,),
                              SizedBox(width: 8,),
                              InkWell(
                                onTap: _launchInstagramUrl,
                                  child: Image.asset(CustomAsset.instagram,width: 30,height: 30,
                                  )
                              ),
                               SizedBox(width: 8,),
                               Image.asset(CustomAsset.linkedIn,width: 30,height: 30,),
                               SizedBox(width: 8,),
                               InkWell(
                                 onTap: _launchYouTubeUrl,
                                   child: Image.asset(
                                       CustomAsset.youtube, width: 30, height: 30
                                   )
                               ),
                             ],
                           ),
                            const SizedBox(height: 20),
                             ],
                        ),
                      ),
                    ],
                  ),
                ),
                  ResponsiveBreakpoints.of(context).isDesktop ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: (){
                        context.goNamed(AppRouteAdmin.tAndC.name);
                      },
                      child: Text(
                        "Term's and Conditions ",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        context.goNamed(AppRouteAdmin.shipping.name);
                      },
                      child: Text(
                        'Shipping and Packaging',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    InkWell(onTap: (){
                      context.goNamed(AppRouteAdmin.privacyPolicy.name);
                    },
                      child: Text(
                        'Privacy Policy',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        context.goNamed(AppRouteAdmin.paymentPolicy.name);
                      },
                      child: Text(
                        'Payment Policy',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        context.goNamed(AppRouteAdmin.refund.name);
                      },
                      child: Text(
                        'Refund & Cancellation Policy',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ) : Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8,top: 8),
                            child: InkWell(
                              onTap: (){
                                context.goNamed(AppRouteAdmin.tAndC.name);
                              },
                              child: Text(
                                "Term's and Conditions ",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 8,top: 8),
                            child: InkWell(
                              onTap: (){
                                context.goNamed(AppRouteAdmin.shipping.name);
                              },
                              child: Text(
                                'Shipping and Packaging',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8,top: 8),
                            child: InkWell(
                              onTap: (){
                                context.goNamed(AppRouteAdmin.privacyPolicy.name);
                              },
                              child: Text(
                                'Privacy Policy',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 8,top: 8),
                            child: InkWell(
                              onTap: (){
                                context.goNamed(AppRouteAdmin.paymentPolicy.name);
                              },
                              child: Text(
                                'Payment Policy',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8,top: 8),
                        child: InkWell(
                          onTap: (){
                            context.goNamed(AppRouteAdmin.refund.name);
                          },
                          child: Text(
                            'Refund & Cancellation Policy',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                SizedBox(height: 20,),
                // Container(
                //   width: MediaQuery.of(context).size.width,
                //   height: 1,
                //   color: KConstantColors.whiteColor,
                //   child: ,
                // ),
                // SizedBox(height: 20,),
                Center(
                  child: Text(
                    'All Rights Reserved © 2025 PaintLib',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCategories(BuildContext context, WidgetRef ref) {
    var categoryList = ref.watch(categoryStateProvider).category;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(
        categoryList?.length ?? 0, // No +1, starts from actual category list
            (index) => Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: InkWell(
            onTap: () {
              if (categoryList != null && categoryList[index].categoryName != null) {
                context.pushNamed(AppRouteAdmin.PaintingByCategory.name, extra: categoryList[index]);
              }
            },
            child: Text(
              categoryList?[index].categoryName.toString() ?? '',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _launchYouTubeUrl() async {
    const String youtubeUrl = 'https://www.youtube.com/@paintlib';
    final Uri url = Uri.parse(youtubeUrl);
    try {
      if (await canLaunchUrl(url)) {
        if(kIsWeb){
          await launchUrl(
            url,
            webOnlyWindowName: '_blank', // Opens in browser on web/mobile
          );
        }
        else {
          await launchUrl(
            url,
            mode: LaunchMode
                .externalApplication, // Opens in browser on web/mobile
          );
        }
      } else {
        throw 'Could not launch $youtubeUrl';
      }
    } catch (e) {
      print('Error launching URL: $e');
      // Optionally show a snackbar or dialog to inform the user
    }
  }

  Future<void> _launchInstagramUrl() async {
    const String youtubeUrl = 'https://www.instagram.com/paintlib/';
    final Uri url = Uri.parse(youtubeUrl);
    try {
      if (await canLaunchUrl(url)) {
        if(kIsWeb){
          await launchUrl(
            url,
            webOnlyWindowName: '_blank', // Opens in browser on web/mobile
          );
        }
        else {
          await launchUrl(
            url,
            mode: LaunchMode
                .externalApplication, // Opens in browser on web/mobile
          );
        }
      } else {
        throw 'Could not launch $youtubeUrl';
      }
    } catch (e) {
      print('Error launching URL: $e');
      // Optionally show a snackbar or dialog to inform the user
    }
  }
}