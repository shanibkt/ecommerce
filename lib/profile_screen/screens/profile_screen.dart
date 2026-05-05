import 'package:ecommerce/bag_screen/screens/payment_methods_screen.dart';
import 'package:ecommerce/bag_screen/screens/shoping_address_screen.dart';
import 'package:ecommerce/profile_screen/screens/my_order_screen.dart';
import 'package:ecommerce/profile_screen/settings_screen/settings_screen.dart';
import 'package:ecommerce/profile_screen/widgets/profile_items_widget.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0XffF9F9F9),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.search_rounded, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "My profile",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://i.pinimg.com/webp/736x/9d/d9/f1/9dd9f1b80bacbf44530ceb98ca2d8003.webp",
                  ),
                  radius: 50,
                ),
                SizedBox(width: 10),
                Column(
                  children: [
                    Text("Monkey D. Luffy"),
                    Text("   luffy@gmail.com"),
                  ],
                ),
              ],
            ),
            SizedBox(height: 14),

            InkWell(
              child: ProfileItemsWidget(
                title: "My orders",
                subtitle: "Already have 12 orders",
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyOrderScreen()),
                );
              },
            ),
            InkWell(
              child: ProfileItemsWidget(
                title: "Shipping addresses",
                subtitle: "3 addresses",
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ShopingAddressScreen(),
                  ),
                );
              },
            ),
            InkWell(
              child: ProfileItemsWidget(
                title: "Payment methods",
                subtitle: "Visa **34",
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentMethodsScreen(),
                  ),
                );
              },
            ),
            ProfileItemsWidget(
              title: "Promocodes",
              subtitle: "You have special promocodes",
            ),
            ProfileItemsWidget(
              title: "My reviews",
              subtitle: "Reviews for 4 items",
            ),
            InkWell(
              child: ProfileItemsWidget(
                title: "Settings",
                subtitle: "Notifications, password",
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
