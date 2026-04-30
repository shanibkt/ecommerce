import 'package:ecommerce/home_screen/widgets/product_card/badge_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProductCard extends StatelessWidget {
  final String discount;
  final Color badgeColor;
  const ProductCard({
    super.key,
    required this.discount,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image + Favorite
        Stack(
          children: [
            Image.asset(
              "assets/images/home_screen/Evening_dresss.png",
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Positioned(
              left: 10,
              top: 4,
              child: DiscountBadge(text: discount, color: badgeColor),
            ),

            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: const Icon(Icons.favorite_border, size: 18),
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        Row(
          children: [
            RatingBarIndicator(
              rating: 4.5,
              itemCount: 5,
              itemSize: 14,
              itemBuilder: (_, __) =>
                  const Icon(Icons.star, color: Colors.amber),
            ),
            const SizedBox(width: 4),
            const Text("(10)", style: TextStyle(fontSize: 11)),
          ],
        ),

        const SizedBox(height: 4),

        const Text(
          "Dorothy Perkins",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),

        const Text("Evening Dress"),

        Row(
          children: const [
            Text(
              "15\$",
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              ),
            ),
            SizedBox(width: 5),
            Text("12\$", style: TextStyle(color: Colors.red)),
          ],
        ),
      ],
    );
  }
}
