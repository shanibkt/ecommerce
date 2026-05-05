import 'package:ecommerce/bag_screen/screens/payment_methods_screen.dart';
import 'package:ecommerce/bag_screen/screens/payment_success.dart';
import 'package:ecommerce/bag_screen/widgets/delivery_method_widget.dart';
import 'package:ecommerce/bag_screen/widgets/shipping_address_widget.dart';
import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        leading: InkWell(
          child: Icon(Icons.arrow_back_ios, color: Colors.black),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Checkout", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Shipping address",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ShippingAddressWidget(title: 'Change'),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Payment",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    child: Text(
                      "Change",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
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
                ],
              ),
            ),
            SizedBox(height: 7),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                children: [
                  Image.network(
                    width: 80,
                    height: 45,
                    "https://i.pinimg.com/1200x/79/77/9f/79779f77d2a5aa5eca98d313c10c7f0e.jpg",
                  ),
                  SizedBox(width: 20),
                  Text("**** **** **** 3947"),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Delivery method",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  DeliveryMethodWidget(
                    image:
                        'https://i.pinimg.com/736x/37/76/a4/3776a4725391cdfea4f47b60b772ea67.jpg',
                  ),
                  DeliveryMethodWidget(
                    image:
                        'https://i.pinimg.com/736x/c6/2e/38/c62e38db224d3597e962b7c4300f73ad.jpg',
                  ),
                  DeliveryMethodWidget(
                    image:
                        'https://i.pinimg.com/736x/cd/36/e8/cd36e8d6681af844d3da0c48d1536d1c.jpg',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text("Order: ", style: TextStyle(color: Colors.grey)),
                        Text(
                          "112\$",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text(
                          "Delivery: ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          "15\$",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text("Summery: ", style: TextStyle(color: Colors.grey)),
                        Text(
                          "127\$",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              child: ViewAllButtonWidget(text: "SUBMIT ORDER"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentSuccess()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
