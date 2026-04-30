import 'package:ecommerce/home_screen/widgets/product_card/badge_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String type;
  final double price;
  final String image;
  final double rating;

  final String discount;
  final Color badgeColor;

  const ProductCard({
    super.key,
    required this.name,
    required this.type,
    required this.price,
    required this.image,
    required this.rating,
    required this.discount,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Image.network(
              image, // ✅ dynamic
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
              rating: rating, // ✅ dynamic
              itemCount: 5,
              itemSize: 14,
              itemBuilder: (_, __) =>
                  const Icon(Icons.star, color: Colors.amber),
            ),
            const SizedBox(width: 4),
            Text("(10)", style: TextStyle(fontSize: 11)),
          ],
        ),

        const SizedBox(height: 4),

        Text(
          type, // ✅ dynamic (brand/type)
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),

        Text(name), // ✅ dynamic

        Row(
          children: [
            Text(
              "${price + 3}\$", // fake old price
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                color: Colors.grey,
              ),
            ),
            SizedBox(width: 5),
            Text("$price\$", style: TextStyle(color: Colors.red)),
          ],
        ),
      ],
    );
  }
}
