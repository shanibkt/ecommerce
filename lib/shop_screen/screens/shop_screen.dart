import 'package:ecommerce/shop_screen/screens/kids_section_screen.dart';
import 'package:ecommerce/shop_screen/screens/mens_section_screen.dart';
import 'package:ecommerce/shop_screen/screens/women_section_screen.dart';
import 'package:ecommerce/shop_screen/widget/appBar_widget.dart';
import 'package:ecommerce/shop_screen/widget/tab_bar_widget.dart';
import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(text: "Categories"),
      body: CustomTabSection(
        tabs: ["Women", "Men", "Kids"],
        views: [WomenSectionScreen(), MensSectionScreen(), KidsSectionScreen()],
      ),
    );
  }
}
