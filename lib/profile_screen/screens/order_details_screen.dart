import 'package:ecommerce/profile_screen/widgets/feedback_button_widget.dart';
import 'package:ecommerce/profile_screen/widgets/order_detail_item_list_widget.dart';
import 'package:ecommerce/profile_screen/widgets/recorder_button_widget.dart';
import 'package:flutter/material.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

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
        title: Text("Order Details", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Icon(Icons.search, color: Colors.black, size: 25),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Order No.1947034",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  Text("05-12-2019"),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          Text("Tracking number"),
                          SizedBox(width: 10),
                          Text("IW3475453455"),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "Delivered",
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(children: [Text("3 items")]),
              OrderDetailItemListWidget(
                image:
                    "https://i.pinimg.com/webp/736x/7a/56/49/7a5649b6dea68012b2544668b665e125.webp",
                title: "Pullover",
                color: "Grey",
                size: "L",
                price: "51\$",
                subtitle: 'subtitle',
                units: '1',
              ),
              OrderDetailItemListWidget(
                image:
                    "https://i.pinimg.com/webp/736x/7a/56/49/7a5649b6dea68012b2544668b665e125.webp",
                title: "Pullover",
                color: "Grey",
                size: "L",
                price: "51\$",
                subtitle: 'subtitle',
                units: '1',
              ),
              OrderDetailItemListWidget(
                image:
                    "https://i.pinimg.com/webp/736x/7a/56/49/7a5649b6dea68012b2544668b665e125.webp",
                title: "Pullover",
                color: "Grey",
                size: "L",
                price: "51\$",
                subtitle: 'subtitle',
                units: '1',
              ),
              SizedBox(height: 10),
              Text(
                "Order information",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              Row(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "shipping Address:",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 30),
                  Text(
                    "3 Newbridge Court, Chino Hills,\nCA 91709, United States",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: .center,
                children: [
                  Text("Payment method", style: TextStyle(color: Colors.grey)),
                  SizedBox(width: 30),
                  Image.network(
                    width: 80,
                    height: 45,
                    "https://i.pinimg.com/1200x/79/77/9f/79779f77d2a5aa5eca98d313c10c7f0e.jpg",
                  ),
                  Text(
                    "**** **** **** 3947",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),

              Row(
                crossAxisAlignment: .center,
                children: [
                  Text(
                    "Delivery method: ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 30),
                  Text(
                    "FedEx, 3 days , 15\$",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: .center,
                children: [
                  Text(
                    "Discount:               ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 30),
                  Text(
                    "10%,Personal promo code",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: .center,
                children: [
                  Text(
                    "Total Amount:      ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  SizedBox(width: 30),
                  Text("133\$", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(19.0),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [RecorderButtonWidget(), FeedbackButtonWidget()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
