import 'dart:async';

import 'package:ecommerce/home_screen/widgets/banner/pageview_builder_widget.dart';
import 'package:ecommerce/home_screen/widgets/banner/service/image_calling.dart';
import 'package:ecommerce/home_screen/widgets/header_section/header_widget.dart';
import 'package:ecommerce/home_screen/widgets/product_card/product_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _controller;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = PageController();

    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.hasClients) {
        currentIndex++;

        if (currentIndex >= banners.length) {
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            BannerCarousel(banners: banners),
            SizedBox(height: 15),

            // SALE SECTION
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: "Sale",
                    subtitle: "Super summer sale",
                    onTap: () {
                      print("View all clicked");
                    },
                  ),

                  SizedBox(height: 10),
                  SizedBox(
                    height: 280, // 👈 important (height of card)
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: SizedBox(
                            width: 160, // 👈 width of each card
                            child: const ProductCard(
                              discount: '-20%',
                              badgeColor: Colors.red,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // NEW SECTION
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: "New",
                    subtitle: "You've never seen it before!",
                    onTap: () {
                      print("View all clicked");
                    },
                  ),

                  SizedBox(height: 10),
                  SizedBox(
                    height: 280, // 👈 important (height of card)
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 6,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: SizedBox(
                            width: 160, // 👈 width of each card
                            child: const ProductCard(
                              discount: 'NEW',
                              badgeColor: Colors.black,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
