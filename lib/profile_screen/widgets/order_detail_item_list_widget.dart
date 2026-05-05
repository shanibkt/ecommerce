import 'package:flutter/material.dart';

class OrderDetailItemListWidget extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;
  final String color;
  final String units;
  final String size;
  final String price;

  const OrderDetailItemListWidget({
    super.key,
    required this.image,
    required this.title,
    required this.color,
    required this.size,
    required this.price,
    required this.subtitle,
    required this.units,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        height: 120,
        child: Row(
          spacing: 10,
          children: [
            Expanded(
              flex: 2,
              child: Image.network(
                image,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  Row(
                    children: [
                      Text(
                        "Color: $color",
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Size: : $size",
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        "Units: $units",
                        style: TextStyle(color: Colors.grey, fontSize: 11),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: Text(
                          "$price\$",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
