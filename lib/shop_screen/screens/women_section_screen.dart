import 'package:ecommerce/shop_screen/categories/screens/new_categories_screen.dart';
import 'package:ecommerce/shop_screen/widget/categories_item_card.dart';
import 'package:flutter/material.dart';

class WomenSectionScreen extends StatelessWidget {
  const WomenSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NewCategoriesScreen(),
                  ),
                );
              },
              child: CategoriesItemCard(
                text: 'New',
                image: Image.network(
                  "https://i.pinimg.com/webp/736x/05/ee/43/05ee43367c5b58948c3d3af833e95751.webp",
                ),
              ),
            ),
          ),
          CategoriesItemCard(
            text: 'Clothes',
            image: Image.network(
              "https://i.pinimg.com/1200x/8a/3d/28/8a3d28f96c563dd6e15db64cac024454.jpg",
            ),
          ),
          CategoriesItemCard(
            text: 'Shoes',
            image: Image.network(
              "https://i.pinimg.com/webp/1200x/19/fd/a8/19fda87914c0f9cbaf91022ee1c5d40b.webp",
            ),
          ),
          CategoriesItemCard(
            text: 'Accesories',
            image: Image.network(
              "https://i.pinimg.com/736x/af/de/ae/afdeaed7cca342cb6d5063b546b9bcb2.jpg",
            ),
          ),
        ],
      ),
    );
  }
}
