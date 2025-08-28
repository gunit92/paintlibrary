import 'package:flutter/material.dart';
import 'banner_m.dart';


class BannerMStyle1 extends StatelessWidget {
  const BannerMStyle1({
    super.key,
    this.image = "https://api.paintlib.in/api/banner/getbannerimage/17429710517479030.png",
    required this.text,
    required this.press,
  });
  final String? image;
  final String text;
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
                text,
                style: const TextStyle(
                  fontSize: 16, // Assuming a default size; adjust if needed
                  color: Colors.white, // Assuming white text for visibility; adjust if needed
                ),
              ),




              // const Spacer(flex: 2),
              // SizedBox(
              //   width: MediaQuery.of(context).size.width * 0.75,
              //   child: Text(
              //     text,
              //     style: const TextStyle(
              //       fontWeight: FontWeight.w600,
              //       fontSize: 24,
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
              // const Spacer(),
              // const Text(
              //   "Shop now",
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontWeight: FontWeight.w600,
              //   ),
              // ),
              // const SizedBox(
              //   width: 64,
              //   child: Divider(
              //     color: Colors.white,
              //     thickness: 2,
              //   ),
              // ),
              // const Spacer(flex: 2),

              // High quality rendering

            ],
          ),
        ),
      ],
    );
  }
}
