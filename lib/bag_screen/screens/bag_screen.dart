import 'package:ecommerce/bag_screen/screens/checkout_screen.dart';
import 'package:ecommerce/bag_screen/widgets/my_bag_items_widget.dart';
import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';

class BagScreen extends StatelessWidget {
  const BagScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Icon(Icons.search_rounded, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "My Bag",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 10),
            MyBagItemsWidget(
              image:
                  "https://i.pinimg.com/webp/1200x/53/87/a3/5387a37f0b4d296c0f73780ee3a8cafa.webp",

              title: "Pullover",
              color: "pink",
              size: "L",
              count: 1,
              price: "48",
            ),
            MyBagItemsWidget(
              image:
                  "https://i.pinimg.com/1200x/85/d0/ea/85d0eae4d769e040e7847df6c8d40039.jpg",
              title: "Oversized T-Shirt",
              color: "cream",
              size: "XL",
              count: 2,
              price: "50",
            ),
            MyBagItemsWidget(
              image:
                  "https://i.pinimg.com/1200x/bd/1c/43/bd1c434301860157fb90fed257dad68d.jpg",

              title: "Minimal Tee",
              color: "Light Brown",
              size: "M",
              count: 5,
              price: "20",
            ),

            SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 8,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Enter your promo code",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.08),
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [Text("Total amount: "), Text("124\$")],
            ),
            InkWell(
              child: ViewAllButtonWidget(text: "CHECK OUT"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CheckoutScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
