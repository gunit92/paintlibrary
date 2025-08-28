import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/core/data/models/location_model.dart';
import 'package:paint_lib/core/data/models/product_model.dart';
import 'package:paint_lib/modules/Homepage/components/Banner/banner_bottom.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'components/product_card.dart';
import 'HomeAppbar.dart';
import 'components/Banner/S/banner_category.dart';

class PaintingByCategory extends HookConsumerWidget {
  CategoryModel? category;
  LocationModel? location;
   PaintingByCategory({this.category,this.location,super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
      useEffect(() {
        if(category!=null) {
          ref
            .read(productStateProvider.notifier)
            .fetchProductsByCategory(context, category!.sId.toString());
        return null;
        }
        else if(location==null){
          ref.read(productStateProvider.notifier).fetchActiveProducts(context,);}
        else if(location!=null){
          ref.read(productStateProvider.notifier).fetchProductsByLocation(context,location!.id.toString());
        }
        return null;
      }, []);
      var productList;
      if(category!=null || location == null)
     productList=category!=null ? ref.watch(productStateProvider).productByCategory![category!.sId.toString()] : ref.watch(productStateProvider).products;
      if(location!=null)
         productList=ref.watch(productStateProvider).productsbyLocation;

      print(productList);
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: HomeAppbar(0)), // HomeAppBar remains fixed
            if(category!=null)
            SliverToBoxAdapter(
              child: SizedBox(
                height: ResponsiveBreakpoints.of(context).isDesktop ? 350 : 200,
                width: double.infinity,
                child: BannerCategory(
                  press: () {},
                  title:category!=null? category!.categoryName.toString():'All',
                  image: 'https://images.pexels.com/photos/1058770/pexels-photo-1058770.jpeg?auto=compress&cs=tinysrgb&w=800',
                ),
              ),
            ),
            if(location!=null)
            SliverToBoxAdapter(
              child: BannerCategory(
                press: () {},
                title:location!=null? (location!.area.toString()+"- "+ location!.pinCode.toString()):'All',
                image: 'https://images.pexels.com/photos/1058770/pexels-photo-1058770.jpeg?auto=compress&cs=tinysrgb&w=800',
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20,)),
            if(productList!=null&& productList!=[])
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                  return ProductCard(
                    image: productList[index].images!.isNotEmpty ? productList[index].images!.first : '',
                    brandName: productList[index].supplier.toString(),
                    title: productList[index].title.toString(),
                    price: productList[index].originalPrice!.toDouble(),
                    priceAfetDiscount: productList[index].totalPrice,
                    dicountpercent: productList[index].discount!.toInt(),
                    press: () {
                      context.pushNamed(AppRouteAdmin.paintingDetails.name,extra:productList[index].id);
                    },
                  );
                },
                childCount: productList!.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ResponsiveBreakpoints.of(context).isDesktop ? 5 : 2, // Number of columns
                childAspectRatio: 0.76, // Aspect ratio of each item
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
              ),
            ),
            if(productList==null || (productList as List<ProductsModel>).isEmpty)
              SliverToBoxAdapter(child: SizedBox(
                height: 100,
                  width: 100,
                  child: Center(child: Text("No Product Found")))),
            SliverToBoxAdapter(child: SizedBox(height: 20,)),
            SliverToBoxAdapter(
              child: SizedBox(
                height: ResponsiveBreakpoints.of(context).isDesktop ? 600 : 120,
                width: double.infinity,
                child: BannerBottom(
                  title: "Black \nfriday",
                  subtitle: "50% Off",
                  bottomText: "Collection".toUpperCase(),
                  press: () {
                    Navigator.pushNamed(context, "onSaleScreenRoute");
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 16 / 4)),
          ],
        ),
      ),
    );  }
}
