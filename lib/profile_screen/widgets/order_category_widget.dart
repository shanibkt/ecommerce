import 'package:flutter/material.dart';

class OrderCategoryWidget extends StatelessWidget {
  final Color? boxcolor;
  final Color? titlecolor;
  final String text;
  const OrderCategoryWidget({
    super.key,
    required this.text,
    this.boxcolor,
    this.titlecolor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: boxcolor,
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
          padding: const EdgeInsets.all(8.0),
          child: Text("    $text    ", style: TextStyle(color: titlecolor)),
        ),
      ),
    );
  }
}
