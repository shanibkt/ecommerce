import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 33,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),

            GestureDetector(
              onTap: onTap,
              child: const Text("View all", style: TextStyle(fontSize: 12)),
            ),
          ],
        ),

        const SizedBox(height: 4),

        Text(subtitle, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
