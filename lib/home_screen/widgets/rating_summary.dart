import 'package:flutter/material.dart';

class RatingSummary extends StatelessWidget {
  const RatingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Big score and total ratings
        const Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '4.3',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '23 ratings',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),
        // Right Column: Rating distribution bars
        Expanded(
          flex: 5,
          child: Column(
            children: [
              _buildRatingBarRow(5, 12, 23),
              _buildRatingBarRow(4, 5, 23),
              _buildRatingBarRow(3, 4, 23),
              _buildRatingBarRow(2, 2, 23),
              _buildRatingBarRow(1, 0, 23),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRatingBarRow(int starCount, int count, int total) {
    // Prevent division by zero
    final percentage = total > 0 ? count / total : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _buildStarRow(starCount),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 8,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFFDB3022), // Red brand color
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 20,
            child: Text(
              count.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarRow(int starCount) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: List.generate(5, (index) {
        return Icon(
          Icons.star,
          size: 14,
          color: index < starCount ? Colors.amber : Colors.transparent,
        );
      }),
    );
  }
}
