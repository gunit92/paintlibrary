import 'package:flutter/material.dart';
import 'banner_m.dart';

class BannerMStyle4 extends StatelessWidget {
  const BannerMStyle4({
    super.key,
    this.image = "https://api.paintlib.in/api/banner/getbannerimage/17429718889576046.png",
    required this.title,
    required this.press,
    required this.discountParcent,
    this.subtitle,
  });
  final String? image;
  final String title;
  final String? subtitle;
  final int discountParcent;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return BannerM(
      image: image!,
      press: press,
      children: [
        // Padding(
        //   padding: const EdgeInsets.all(16),
        //   child: Row(
        //     crossAxisAlignment: CrossAxisAlignment.center,
        //     children: [
        //       Expanded(
        //         child: Column(
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             if (subtitle != null)
        //               Container(
        //                 padding: const EdgeInsets.symmetric(
        //                     horizontal: 16 / 2,
        //                     vertical: 16 / 8),
        //                 color: Colors.white70,
        //                 child: Text(
        //                   subtitle!,
        //                   style: const TextStyle(
        //                     color: Colors.black54,
        //                     fontWeight: FontWeight.bold,
        //                     fontSize: 12,
        //                   ),
        //                 ),
        //               ),
        //             const SizedBox(height: 16 / 2),
        //             Text(
        //               title.toUpperCase(),
        //               style: const TextStyle(
        //                 fontSize: 28,
        //                 fontWeight: FontWeight.w900,
        //                 color: Colors.white,
        //                 height: 1,
        //               ),
        //             ),
        //             // const SizedBox(height: 16 / 4),
        //             // Text(
        //             //   "UP TO $discountParcent% OFF",
        //             //   style: const TextStyle(
        //             //     color: Colors.white,
        //             //     fontSize: 12,
        //             //     fontWeight: FontWeight.bold,
        //             //   ),
        //             // )
        //           ],
        //         ),
        //       ),
        //       const SizedBox(width: 16),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}
