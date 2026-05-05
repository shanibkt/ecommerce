import 'package:flutter/material.dart';

import '../widgets/rating_summary.dart';
import '../widgets/review_card.dart';
import '../widgets/write_review_bottom_sheet.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  bool _withPhoto = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                const Text(
                  'Rating&Reviews',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),

                // Top Summary Section
                const RatingSummary(),

                const SizedBox(height: 32),

                // Reviews Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      '8 reviews',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Checkbox(
                          value: _withPhoto,
                          onChanged: (value) {
                            setState(() {
                              _withPhoto = value ?? false;
                            });
                          },
                          activeColor: Colors.black,
                        ),
                        const Text('With photo'),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Review List
                const ReviewCard(
                  username: 'Helene Moore',
                  date: 'June 5, 2019',
                  rating: 4.0,
                  content:
                      'The dress is great! Very classy and comfortable. It fit perfectly! I\'m 5\'7" and 130 pounds. I am a 34B chest. This dress would be too long for those who are shorter but could be hemmed. I wouldn\'t recommend it for those big chested as I am smaller chested and it fit me perfectly. The underarms were not too wide and the dress was made well.',
                  avatarUrl:
                      'https://i.pravatar.cc/150?img=1', // Placeholder avatar
                ),
                const ReviewCard(
                  username: 'Kate Doe',
                  date: 'June 4, 2019',
                  rating: 5.0,
                  content: 'Amazing dress! Received a lot of compliments.',
                  avatarUrl:
                      'https://i.pravatar.cc/150?img=9', // Placeholder avatar
                ),
                // Add some empty space at bottom so FAB doesn't cover content
                const SizedBox(height: 80),
              ],
            ),
          ),

          // Write a review Floating Button
          Positioned(
            right: 16,
            bottom: 32,
            child: ElevatedButton.icon(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) {
                    return const WriteReviewBottomSheet();
                  },
                );
              },
              icon: const Icon(Icons.edit, color: Colors.white, size: 16),
              label: const Text(
                'Write a review',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(
                  0xFFDB3022,
                ), // App primary red color
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
