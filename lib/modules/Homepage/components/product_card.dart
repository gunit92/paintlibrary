import 'package:flutter/material.dart';
import 'package:paint_lib/core/api_config.dart';
import 'package:paint_lib/utils/constants/colors.dart';
import 'network_product_with_loader.dart';


class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.brandName,
    required this.title,
    required this.price,
    this.priceAfetDiscount,
    this.dicountpercent,
    required this.press,
  });
  final String image, brandName, title;
  final double price;
  final double? priceAfetDiscount;
  final int? dicountpercent;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: press,
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: KConstantColors.grey.withOpacity(0.2),
          // border: Border.all(
          //   color: KConstantColors.blackColor,
          //   width: 2
          // )

        ),
        padding: EdgeInsets.all(10),
        child:
        NetworkProductWithLoader(ApiConfig.imageUrl+image, radius: 8),

        // Column(
        //   children: [
        //     AspectRatio(
        //       aspectRatio: 0.8,
        //       child: Stack(
        //         children: [
        //           NetworkImageWithLoader(ApiConfig.imageUrl+image, radius: 8),
        //           if (dicountpercent != null)
        //             Positioned(
        //               right: 16 / 2,
        //               top: 16 / 2,
        //               child: Container(
        //                 padding: const EdgeInsets.symmetric(
        //                     horizontal: 16 / 2),
        //                 height: 16,
        //                 decoration: const BoxDecoration(
        //                   color: KConstantColors.darkRedColor,
        //                   borderRadius: BorderRadius.all(
        //                       Radius.circular(16)),
        //                 ),
        //                 child: Text(
        //                   "$dicountpercent% off",
        //                   style: const TextStyle(
        //                       color: Colors.white,
        //                       fontSize: 10,
        //                       fontWeight: FontWeight.w500),
        //                 ),
        //               ),
        //             ),
        //         Align(
        //           alignment: Alignment.bottomCenter,
        //           child: SizedBox(
        //             height: 30,
        //             child: Container(
        //               alignment: Alignment.center,
        //               decoration: BoxDecoration(
        //                 color: KConstantColors.whiteColor.withOpacity(0.6),
        //                 borderRadius: BorderRadius.only(bottomLeft: Radius.circular(8),bottomRight: Radius.circular(8))
        //               ),
        //               child: Text(
        //                   title,
        //                   maxLines: 1,
        //                   overflow: TextOverflow.ellipsis,
        //                   style: KCustomTextStyle.kSemiBold(context, FontSize.kSmall14,Colors.black)
        //               ),
        //             ),
        //           ),
        //         )
        //         ],
        //       ),
        //     ),
        //     // Expanded(
        //     //   child: Padding(
        //     //     padding: const EdgeInsets.symmetric(
        //     //         horizontal: 16 / 2, vertical: 16 / 2),
        //     //     child: Column(
        //     //       crossAxisAlignment: CrossAxisAlignment.start,
        //     //       children: [
        //     //         // Text(
        //     //         //   brandName.toUpperCase(),
        //     //         //   style: Theme.of(context)
        //     //         //       .textTheme
        //     //         //       .bodyMedium!
        //     //         //       .copyWith(fontSize: 10),
        //     //         // ),
        //     //         // const SizedBox(height: 16 / 2),
        //     //         Text(
        //     //           title,
        //     //           maxLines: 2,
        //     //           overflow: TextOverflow.ellipsis,
        //     //           style: KCustomTextStyle.kSemiBold(context, FontSize.kSmall14)
        //     //         ),
        //     //         const Spacer(),
        //     //         priceAfetDiscount != null
        //     //             ? Row(
        //     //                 children: [
        //     //                   Text(
        //     //                     "\$$priceAfetDiscount",
        //     //                     style: const TextStyle(
        //     //                       color: Color(0xFF31B0D8),
        //     //                       fontWeight: FontWeight.w500,
        //     //                       fontSize: 12,
        //     //                     ),
        //     //                   ),
        //     //                   const SizedBox(width: 16 / 4),
        //     //                   Text(
        //     //                     "\$$price",
        //     //                     style: TextStyle(
        //     //                       color: Theme.of(context)
        //     //                           .textTheme
        //     //                           .bodyMedium!
        //     //                           .color,
        //     //                       fontSize: 10,
        //     //                       decoration: TextDecoration.lineThrough,
        //     //                     ),
        //     //                   ),
        //     //                 ],
        //     //               )
        //     //             : Text(
        //     //                 "\$$price",
        //     //                 style: const TextStyle(
        //     //                   color: Color(0xFF31B0D8),
        //     //                   fontWeight: FontWeight.w500,
        //     //                   fontSize: 12,
        //     //                 ),
        //     //               ),
        //     //       ],
        //     //     ),
        //     //   ),
        //     // ),
        //   ],
        // ),
      ),
    );
  }
}
