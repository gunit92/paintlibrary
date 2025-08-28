import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:paint_lib/provider/category_provider.dart';
import 'package:paint_lib/router/admin_routes.dart';
import 'package:paint_lib/utils/constants/colors.dart';

// For preview
class CategoryModel {
  final String name;
  final String? svgSrc, route;

  CategoryModel({
    required this.name,
    this.svgSrc,
    this.route,
  });
}
// End For Preview

class Categories extends HookConsumerWidget {
  const Categories({
    super.key,
  });

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    useEffect(() {
      ref.read(categoryStateProvider.notifier).fetchActiveCategory(context);
      return null;
    }, []);


    var categoryList=ref.watch(categoryStateProvider).category;

    return categoryList!=null?SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ...List.generate(
            categoryList.length+1,
            (index) => Padding(
              padding: EdgeInsets.only(
                  left: index == 0 ? 10 : 15,
                  right:
                      index == categoryList.length - 1 ? 5 : 10),
              child: CategoryBtn(
                category: index==0?"All":categoryList[index-1].categoryName.toString(),
                // svgSrc: categoryList[index],
                isActive: index == 0,
                press: () {
                  if(index==0){
                    context.pushNamed(AppRouteAdmin.PaintingByCategory.name,);
                  }
                  else
                  if (categoryList[index-1].categoryName != null) {
                    context.pushNamed(AppRouteAdmin.PaintingByCategory.name,extra: categoryList[index-1]);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    ):Container();
  }
}

class CategoryBtn extends StatelessWidget {
  const CategoryBtn({
    super.key,
    required this.category,
    this.svgSrc,
    required this.isActive,
    required this.press,
  });

  final String category;
  final String? svgSrc;
  final bool isActive;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      borderRadius: const BorderRadius.all(Radius.circular(30)),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: isActive ? KConstantColors.primaryColor : Colors.transparent,
          border: Border.all(
              color: isActive
                  ? Colors.transparent
                  : Theme.of(context).dividerColor),
          borderRadius: const BorderRadius.all(Radius.circular(30)),
        ),
        child: Row(
          children: [
            // if (svgSrc != null)
            //   Image.asset(
            //     svgSrc!,
            //     height: 20,
            //     // colorFilter: ColorFilter.mode(
            //     //   isActive ? Colors.white : Theme.of(context).iconTheme.color!,
            //     //   BlendMode.srcIn,
            //     // ),
            //   ),
            if (svgSrc != null) const SizedBox(width: 10 / 2),
            Text(
              category,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? Colors.white
                    : Theme.of(context).textTheme.bodyLarge!.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
