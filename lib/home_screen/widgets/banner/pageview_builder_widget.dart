import 'dart:async';

import 'package:ecommerce/home_screen/widgets/banner/banner_image_widget.dart';
import 'package:ecommerce/home_screen/widgets/banner/banner_indicator_widget.dart';
import 'package:ecommerce/home_screen/widgets/banner/banner_text_widget.dart';
import 'package:flutter/material.dart';

class BannerCarousel extends StatefulWidget {
  final List<Map<String, String>> banners;

  const BannerCarousel({super.key, required this.banners});

  @override
  State<BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<BannerCarousel> {
  late PageController _controller;
  int currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.hasClients) {
        currentIndex++;

        if (currentIndex >= widget.banners.length) {
          currentIndex = 0;
        }

        _controller.animateToPage(
          currentIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      width: double.infinity,
      child: Stack(
        children: [
          BannerImageView(
            controller: _controller,
            banners: widget.banners,
            onPageChanged: (index) {
              setState(() => currentIndex = index);
            },
          ),

          BannerTextOverlay(title: widget.banners[currentIndex]["title"]!),

          BannerIndicator(
            count: widget.banners.length,
            currentIndex: currentIndex,
          ),
        ],
      ),
    );
  }
}
