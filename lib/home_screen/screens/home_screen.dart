import 'dart:async';
import 'package:ecommerce/home_screen/screens/product_detail_screen.dart';
import 'package:ecommerce/home_screen/service/local_datas.dart';
import 'package:ecommerce/home_screen/widgets/banner/pageview_builder_widget.dart';
import 'package:ecommerce/home_screen/widgets/banner/service/image_calling.dart';
import 'package:ecommerce/home_screen/widgets/header_section/header_widget.dart';
import 'package:ecommerce/home_screen/widgets/product_card/product_card_widget.dart';
import 'package:flutter/material.dart';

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
                    height: 290, // 👈 important (height of card)
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: LocalDatas.products.length,
                      itemBuilder: (context, index) {
                        final product = LocalDatas.products[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: SizedBox(
                            width: 160, // 👈 width of each card
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ProductDetailScreen(
                                      image: product["image"],
                                      title: product["name"],
                                      subtitle: product["type"],
                                      price: product["price"],
                                      rating: product["rating"],
                                    ),
                                  ),
                                );
                              },
                              child: ProductCard(
                                discount: '-20%',
                                badgeColor: Colors.red,
                                name: product["name"],
                                type: product["type"],
                                price: product["price"],
                                image: product["image"],
                                rating: product["rating"],
                              ),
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
                    height: 290, // 👈 important (height of card)
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: LocalDatas.products.length,
                      itemBuilder: (context, index) {
                        final product = LocalDatas.products[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: SizedBox(
                            width: 160, // 👈 width of each card
                            child: ProductCard(
                              discount: 'NEW',
                              badgeColor: Colors.black,
                              name: product["name"],
                              type: product["type"],
                              price: product["price"],
                              image: product["image"],
                              rating: product["rating"],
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
