import 'package:ecommerce/profile_screen/screens/order_details_screen.dart';
import 'package:ecommerce/profile_screen/widgets/order_category_widget.dart';
import 'package:ecommerce/profile_screen/widgets/order_detial_container_widget.dart';
import 'package:flutter/material.dart';

class MyOrderScreen extends StatelessWidget {
  const MyOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: InkWell(
          child: Icon(Icons.arrow_back_ios, color: Colors.black),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.search, color: Colors.black, size: 25),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "My Oders",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    OrderCategoryWidget(
                      text: "Deliverd",
                      boxcolor: Colors.black,
                      titlecolor: Colors.white,
                    ),
                    OrderCategoryWidget(
                      text: "Processing",
                      titlecolor: Colors.black,
                    ),
                    OrderCategoryWidget(
                      text: "Cancelled",
                      titlecolor: Colors.black,
                    ),
                  ],
                ),
              ),
              InkWell(
                child: OrderDetialContainerWidget(),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrderDetailsScreen(),
                    ),
                  );
                },
              ),
              OrderDetialContainerWidget(),
              OrderDetialContainerWidget(),
              OrderDetialContainerWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
