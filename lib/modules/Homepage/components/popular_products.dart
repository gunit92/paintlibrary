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

class CuratedCollections extends HookConsumerWidget {
  final CategoryModel categoryModel;

  const CuratedCollections(this.categoryModel, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scrollController = useScrollController();
    final isAtStart = useState(true); // Initially at the start
    final isAtEnd = useState(false);  // Not at the end

    useEffect(() {
      ref.read(productStateProvider.notifier).fetchActiveProducts(context);

      void scrollListener() {
        isAtStart.value = scrollController.offset <= 0;
        isAtEnd.value = scrollController.position.maxScrollExtent - scrollController.offset <= 1;
      }

      scrollController.addListener(scrollListener);
      return () => scrollController.removeListener(scrollListener);
    }, []);

    final productList = ref.watch(productStateProvider).products ?? [];

    void scrollLeft() {
      if (!isAtStart.value) {
        scrollController.animateTo(
          scrollController.offset - 350,
          duration: const Duration(milliseconds: 350),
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

    return productList.isNotEmpty
        ? Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            "All Paintings",
            style: KCustomTextStyle.kBold(context, FontSize.kNormal),
          ),
        ),
        SizedBox(
          height: 220,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: productList.length,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                itemBuilder: (context, index) {
                  final product = productList[index];

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ProductCard(
                      image: product.images?.isNotEmpty == true
                          ? product.images!.first
                          : '',
                      brandName: product.supplier ?? 'Unknown',
                      title: product.title ?? 'No Title',
                      price: product.originalPrice?.toDouble() ?? 0.0,
                      priceAfetDiscount: product.totalPrice ?? 0.0,
                      dicountpercent: product.discount?.toInt() ?? 0,
                      press: () {
                        context.pushNamed(
                          AppRouteAdmin.paintingDetails.name,
                          extra: product.id,
                        );
                      },
                    ),
                  );
                },
              ),

              // Left Arrow - Hidden when at the start
    if (productList.length > 4) ...[
    if (!isAtStart.value)
    Positioned(
    left: 0,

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
                ]
            ],
          ),
        ),
      ],
    )
        : const SizedBox();
  }
}
