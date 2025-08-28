import 'package:flutter/material.dart';
import 'banner_m.dart';

class BannerMStyle2 extends StatelessWidget {
  const BannerMStyle2({
    super.key,
    this.image = "https://api.paintlib.in/api/banner/getbannerimage/17429715018884643.png",
    required this.title,
    required this.press,
    this.subtitle,
    required this.discountParcent,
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
    Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    title,
    style: const TextStyle(
    fontSize: 16,
    color: Colors.white,
    ),
    ),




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
        //             Text(
        //               title.toUpperCase(),
        //               style: const TextStyle(
        //                 fontSize: 28,
        //                 fontWeight: FontWeight.w900,
        //                 color: Colors.white,
        //                 height: 1,
        //               ),
        //             ),
        //             const SizedBox(height: 16 / 4),
        //             if (subtitle != null)
        //               Text(
        //                 subtitle!.toUpperCase(),
        //                 style: const TextStyle(
        //                   color: Colors.white,
        //                   fontWeight: FontWeight.bold,
        //                   fontSize: 12,
        //                 ),
        //               ),
        //           ],
        //         ),
        //       ),
        //       // const SizedBox(width: 16),
        //       // ElevatedButton(
        //       //   onPressed: press,
        //       //   style: ElevatedButton.styleFrom(
        //       //     shape: const CircleBorder(),
        //       //     backgroundColor: Colors.white,
        //       //   ),
        //       //   child: Icon(Icons.arrow_forward_outlined),
        //       // ),
        //     ],
        //   ),
        // ),
        // Align(
        //   alignment: Alignment.topCenter,
        //   child: BannerDiscountTag(percentage: discountParcent),
        // ),
      ],
    ),)]
    );

  }
}
