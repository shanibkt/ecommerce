import 'package:flutter/material.dart';

class DeliveryMethodWidget extends StatelessWidget {
  final String image;

  const DeliveryMethodWidget({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 100,
        width: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(image),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text("2-3 days"),
            ),
          ],
        ),
      ),
    );
  }
}
