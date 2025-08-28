import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'package:paint_lib/modules/Homepage/components/Banner/banner_bottom.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';

import '../../router/customer_routes.dart';
import 'HomeAppbar.dart';
import 'components/Banner/S/banner_category.dart';
import 'components/product_card.dart';

class ActivityNewArrival extends HookConsumerWidget {
  ActivityNewArrival({super.key});

  // Determines how many columns the grid should have based on screen width
  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (ResponsiveBreakpoints.of(context).isDesktop) return 5;
    if (ResponsiveBreakpoints.of(context).isTablet) return 3;
    if (ResponsiveBreakpoints.of(context).isMobile) {
      return width < 400 ? 1 : 2;
    }

    return 2; // Fallback default
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Trigger fetch on widget mount
    useEffect(() {
      ref.read(productStateProvider.notifier).fetchNewArrivals(context);
      return null;
    }, []);

    final productList = ref.watch(productStateProvider).newArrivals;
    final isMobile = ResponsiveBreakpoints.of(context).isMobile;
    final crossAxisCount = _getCrossAxisCount(context);

    return productList != null
        ?

     WillPopScope(
      onWillPop: () async {
        if (ResponsiveBreakpoints.of(context).isMobile) {
          // Redirect to homepage on mobile
          context.pushNamed(AppRouteCustomer.homepage.name);
          return false; // Prevent default back behavior
        }
        return true; // Default behavior for desktop/tablet
      },
      child:Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: isMobile
            ? Container(
          margin: const EdgeInsets.only(top: 35),
          child: HomeAppbar(0),
        )
            : HomeAppbar(0),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Banner with category info
            SliverToBoxAdapter(
              child: Container(
                height: ResponsiveBreakpoints.of(context).isMobile ? 190 : 300,
                // 👆 Adjust these values as needed
                child: BannerCategory(
                  press: () {},
                  title: 'New Arrivals ',
                  image: 'https://images.pexels.com/photos/1058770/pexels-photo-1058770.jpeg?auto=compress&cs=tinysrgb&w=800',
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),

            // Product Grid

            SliverPadding(
              padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 30.0 : 30.0),

              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (BuildContext context, int index) {
                    final product = productList[index];
                    return ProductCard(
                      image: product.images!.isNotEmpty
                          ? product.images!.first
                          : '',
                      brandName: product.supplier.toString(),
                      title: product.title.toString(),
                      price: product.originalPrice!.toDouble(),
                      priceAfetDiscount: product.totalPrice,
                      dicountpercent: product.discount!.toInt(),
                      press: () {
                        context.pushNamed(
                          AppRouteAdmin.paintingDetails.name,
                          extra: product.id,
                        );
                      },
                    );
                  },
                  childCount: productList.length,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 2 : 4,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.85,

                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 30)),

            // Bottom Banner
            SliverToBoxAdapter(
              child: BannerBottom(
                title: "Black \nfriday",
                subtitle: "50% Off",
                bottomText: "Collection".toUpperCase(),
                press: () {
                  Navigator.pushNamed(context, "onSaleScreenRoute");
                },
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 4)),
          ],
        ),
      ),
    ))
        :  Center(
      child: SizedBox(
        width: 60,
        height: 60,
        child: CircularProgressIndicator(),
      ),
    );
  }
}
