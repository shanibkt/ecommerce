import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BannerTextOverlay extends StatelessWidget {
  final String title;

  const BannerTextOverlay({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 20,
      bottom: 60,
      child: Text(
        title,
        style: GoogleFonts.montserrat(
          fontSize: 45,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.1,
        ),
      ),
    );
  }
}
