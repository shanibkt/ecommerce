import 'package:flutter/material.dart';

class ShippingAddressSelectWidget extends StatelessWidget {
  final String title;

  const ShippingAddressSelectWidget({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.08),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text("Jane Doe"),
                      Text(title, style: TextStyle(color: Colors.red)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text("3 Newbridge Court"),
                  Text("Chino Hills, CA 91709, United States"),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (value) {}),
                      Text("Use as the shipping address"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
