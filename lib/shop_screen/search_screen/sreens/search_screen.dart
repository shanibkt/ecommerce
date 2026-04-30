import 'package:ecommerce/shop_screen/search_screen/sreens/item_click_search_screen.dart';
import 'package:ecommerce/shop_screen/widget/appBar_widget.dart';
import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(text: "Categories", icon: Icons.search),
      body: ListView(
        children: [
          ViewAllButtonWidget(text: 'VIEW ALL ITEMS'),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(
              "Choose category",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(
              title: Text("Tops"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ItemClickSearchScreen(),
                  ),
                );
              },
            ),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Shirt & Blouses"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Cardigans & Sweaters"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Knitwear"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Blazers"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Outwear"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Pants"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Jeans"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Shorts"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Skirts"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: ListTile(title: Text("Dresses"), onTap: () {}),
          ),
          Divider(
            thickness: 1.8,
            indent: 0, // left spacing
            endIndent: 0, // right spacing
            color: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }
}
