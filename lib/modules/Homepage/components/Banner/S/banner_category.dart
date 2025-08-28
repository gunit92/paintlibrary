import 'package:flutter/material.dart';
import 'package:paint_lib/modules/Homepage/components/network_image_with_loader.dart';

class BannerCategory extends StatelessWidget {
  const BannerCategory(
      {super.key,
      required this.image,
      required this.press,
      required this.title,
      });

  final String image;
  final String title;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 5.5,
      child: GestureDetector(
        onTap: press,
        child: Stack(
          children: [
            NetworkImageWithLoader(image, radius: 0),
            Container(color: Colors.black45),
            Center(
              child: Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
