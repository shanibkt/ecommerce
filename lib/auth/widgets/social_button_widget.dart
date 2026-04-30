import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialButtonWidget extends StatelessWidget {
  final String assets;
  final VoidCallback onPressed;
  final bool isLoading;

  const SocialButtonWidget({
    super.key,
    required this.assets,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: 92,
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : SizedBox(
            width: 24,
            height: 24,
            child: SvgPicture.asset(
              assets,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}