import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/core/data/models/category_model.dart';
import 'package:paint_lib/modules/Homepage/components/product_card.dart';
import 'package:paint_lib/provider/product_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/font_size.dart';
import 'package:paint_lib/utils/constants/text_styles.dart';

class BestSellers extends HookConsumerWidget {
  final CategoryModel categoryModel;

  BestSellers(this.categoryModel, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final isAtStart = useState(true);
    final isAtEnd = useState(false);

    useEffect(() {
      ref
          .read(productStateProvider.notifier)
          .fetchProductsByCategory(context, categoryModel.sId.toString());

      void scrollListener() {
        isAtStart.value = scrollController.offset <= 0;
        isAtEnd.value = scrollController.position.maxScrollExtent - scrollController.offset <= 1;
      }

      scrollController.addListener(scrollListener);
      return () => scrollController.removeListener(scrollListener);
    }, []);

    var products = ref.watch(productStateProvider).productByCategory;
    var productList = products?[categoryModel.sId.toString()];

    void scrollLeft() {
      if (!isAtStart.value) {
        scrollController.animateTo(
          scrollController.offset - 300,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }

    void scrollRight() {
      if (!isAtEnd.value) {
        scrollController.animateTo(
          scrollController.offset + 300,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }

    return productList != null
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            categoryModel.categoryName.toString(),
            style: KCustomTextStyle.kBold(context, FontSize.kNormal),
          ),
        ),
        SizedBox(
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: productList.length,
                itemBuilder: (context, index) => Padding(
                  padding: EdgeInsets.only(
                    left: 16,
                    right: index == productList.length - 1 ? 16 : 0,
                  ),
                  child: ProductCard(
                    image: productList[index].images!.isNotEmpty
                        ? productList[index].images!.first
                        : '',
                    brandName: productList[index].supplier.toString(),
                    title: productList[index].title.toString(),
                    price: productList[index].originalPrice!.toDouble(),
                    priceAfetDiscount: productList[index].totalPrice,
                    dicountpercent: productList[index].discount!.toInt(),
                    press: () {
                      context.pushNamed(AppRouteAdmin.paintingDetails.name,
                          extra: productList[index].id);
                    },
                  ),
                ),
              ),
              // Show scroll buttons **only if productList has more than 5 items**
              if (productList.length > 4) ...[
                if (!isAtStart.value)
                  Positioned(
                    left: 0,
                    top:150,
                    child: ElevatedButton(
                      onPressed: scrollLeft,
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.all(8),
                      ),
                      child: const Icon(Icons.arrow_back_outlined),
                    ),
                  ),

                if (!isAtEnd.value)
                  Positioned(
                    right: 0,
                    top: 150,
                    child: ElevatedButton(
                      onPressed: scrollRight,
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.all(8),
                      ),
                      child: const Icon(Icons.arrow_forward_outlined),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    )
        : Container();
  }
}
