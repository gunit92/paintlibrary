import 'dart:async';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'Banner/M/banner_m_style_1.dart';
import 'Banner/M/banner_m_style_2.dart';
import 'Banner/M/banner_m_style_3.dart';
import 'Banner/M/banner_m_style_4.dart';
import 'dot_indicators.dart';

class OffersCarousel extends StatefulWidget {
  const OffersCarousel({super.key});

  @override
  State<OffersCarousel> createState() => _OffersCarouselState();
}

class _OffersCarouselState extends State<OffersCarousel> {
  int _selectedIndex = 0;
  late PageController _pageController;
  late Timer _timer;

  // Offers List
  List offers = [
    BannerMStyle1(
      // text: "New items",
      press: () {}, text: '',
    ),
    BannerMStyle2(
      // title: "Wall Art",
      subtitle: "",
      discountParcent: 50,
      press: () {}, title: '',
    ),
    BannerMStyle3(
      title: "",
      discountParcent: 50,
      press: () {},
    ),
    BannerMStyle4(
      title: "",
      subtitle: "",
      discountParcent: 80,
      press: () {},
    ),
  ];

  @override
  void initState() {
    _pageController = PageController(initialPage: 0);
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_selectedIndex < offers.length - 1) {
        _selectedIndex++;
      } else {
        _selectedIndex = 0;
      }

      _pageController.animateToPage(
        _selectedIndex,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    });
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ResponsiveBreakpoints.of(context).isDesktop ? 520 : 250, // Increased banner height
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: offers.length,
            onPageChanged: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            itemBuilder: (context, index) => SizedBox(
              height: 250, // Ensure each banner takes full height
              child: offers[index],
            ),
          ),
          FittedBox(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                height: 16,
                child: Row(
                  children: List.generate(
                    offers.length,
                        (index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: DotIndicator(
                          isActive: index == _selectedIndex,
                          activeColor: Colors.white70,
                          inActiveColor: Colors.white54,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
