import 'package:flutter/material.dart';

class FeedbackButtonWidget extends StatelessWidget {
  const FeedbackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      height: 35,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text("Leave feedback", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
