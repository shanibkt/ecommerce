import 'package:flutter/material.dart';

class ProfileItemsWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const ProfileItemsWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Icon(Icons.arrow_forward_ios, size: 15),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
