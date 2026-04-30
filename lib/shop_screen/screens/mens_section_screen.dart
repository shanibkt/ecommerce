import 'package:ecommerce/shop_screen/widget/categories_item_card.dart'
    show CategoriesItemCard;
import 'package:flutter/material.dart';

class MensSectionScreen extends StatelessWidget {
  const MensSectionScreen({super.key});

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
                "https://i.pinimg.com/736x/f9/60/b4/f960b483f008d542111502ea6e6e9da8.jpg",
              ),
            ),
          ),
          CategoriesItemCard(
            text: 'Clothes',
            image: Image.network(
              "https://i.pinimg.com/736x/26/6e/ae/266eaeca60d4a79cb1747afefcbeedda.jpg",
            ),
          ),
          CategoriesItemCard(
            text: 'Shoes',
            image: Image.network(
              "https://i.pinimg.com/1200x/f8/c2/a5/f8c2a585afe8905e79c7b4c60799b153.jpg",
            ),
          ),
          CategoriesItemCard(
            text: 'Accesories',
            image: Image.network(
              "https://i.pinimg.com/1200x/91/84/fd/9184fd533235461328940afad9813428.jpg",
            ),
          ),
        ],
      ),
    );
  }
}
