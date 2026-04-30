import 'package:flutter/material.dart';

class BannerImageView extends StatelessWidget {
  final PageController controller;
  final List<Map<String, String>> banners;
  final Function(int) onPageChanged;

  const BannerImageView({
    super.key,
    required this.controller,
    required this.banners,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: banners.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        return Image.asset(banners[index]["image"]!, fit: BoxFit.cover);
      },
    );
  }
}
