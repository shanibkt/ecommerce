import 'package:flutter/material.dart';

class CustomeCategoryWidgets extends StatelessWidget {
  final String text;
  const CustomeCategoryWidgets({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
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
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("     $text     ", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }
}
