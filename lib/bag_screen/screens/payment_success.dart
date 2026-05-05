import 'package:ecommerce/bottum_navigation/bottom_navigation_screen.dart';
import 'package:ecommerce/home_screen/screens/home_screen.dart';
import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 180),
              Image.asset(
                "assets/images/payment_success.png",
                width: 208,
                height: 213,
              ),
              SizedBox(height: 40),
              Text(
                "Success!",
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),

              Text(
                "Your order will be delivered soon, \n Thank you for choosing our app!",
              ),
              SizedBox(height: 200),
              GestureDetector(
                child: ViewAllButtonWidget(text: "CONTINUE SHOPPING"),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BottomNavigationScreen(),
                    ),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
