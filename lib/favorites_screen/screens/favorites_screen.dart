import 'package:ecommerce/favorites_screen/widgets/category_widgets.dart';
import 'package:ecommerce/favorites_screen/widgets/favorites_items_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [Icon(Icons.search, color: Colors.black)],
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "Favorites",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CustomeCategoryWidgets(text: "Summer"),
                        CustomeCategoryWidgets(text: "T-Shirts"),
                        CustomeCategoryWidgets(text: "Shirts"),
                        CustomeCategoryWidgets(text: "Pants"),
                      ],
                    ),
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.filter_list),
                      Text("Filters"),
                      SizedBox(width: 70),
                      Icon(Icons.swap_vert),
                      Text("Price: lowest to high"),
                      SizedBox(width: 66),

                      Icon(Icons.list, size: 29, weight: 10),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView(
                children: [
                  FavoritesItemsWidget(
                    image:
                        "https://i.pinimg.com/736x/9e/58/86/9e5886dcfeb7192de5adb15345f29c51.jpg",
                    title: "Shirt",
                    color: "brown",
                    size: "L",
                    count: 1,
                    price: "32",
                    rating: 5,
                  ),
                  FavoritesItemsWidget(
                    image:
                        "https://i.pinimg.com/736x/80/77/c3/8077c370e94c1df6d2817d64dfa9c467.jpg",
                    title: "Longsleeve Violete",
                    color: "Blue",
                    size: "S",
                    count: 1,
                    price: "46",
                    rating: 4,
                  ),
                  FavoritesItemsWidget(
                    image:
                        "https://i.pinimg.com/736x/22/32/27/223227740bd6cbbbe9c7d27ade7b9658.jpg",
                    title: "Shirt",
                    color: "Grey",
                    size: "S",
                    count: 1,
                    price: "20",
                    rating: 5,
                  ),
                  FavoritesItemsWidget(
                    image:
                        "https://i.pinimg.com/webp/736x/d1/f5/2c/d1f52cfd983660aefe0e9f04553bf216.webp",
                    title: "T-Shirt",
                    color: "brown",
                    size: "XL",
                    count: 1,
                    price: "50",
                    rating: 5,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
