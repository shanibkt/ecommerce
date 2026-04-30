import 'package:ecommerce/shop_screen/widget/categories_item_card.dart';
import 'package:flutter/material.dart';

class KidsSectionScreen extends StatelessWidget {
  const KidsSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: CategoriesItemCard(
              text: 'New',
              image: Image.network(
                "https://i.pinimg.com/webp/236x/ec/af/ef/ecafef7cdde66cf56e132967ba67bd1d.webp",
              ),
            ),
          ),
          CategoriesItemCard(
            text: 'Clothes',
            image: Image.network(
              "https://i.pinimg.com/1200x/54/76/8c/54768c58831e13ee1fdebecbb31384b6.jpg",
            ),
          ),
          CategoriesItemCard(
            text: 'Shoes',
            image: Image.network(
              "https://i.pinimg.com/webp/736x/dd/65/81/dd6581e21dd2bb291eb3d9ecdb8f7e24.webp",
            ),
          ),
          CategoriesItemCard(
            text: 'Accesories',
            image: Image.network(
              "https://i.pinimg.com/webp/736x/84/d7/79/84d7791661f854b7a00aebcededf5759.webp",
            ),
          ),
        ],
      ),
    );
  }
}
