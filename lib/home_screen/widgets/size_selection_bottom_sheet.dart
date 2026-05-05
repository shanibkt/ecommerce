import 'package:flutter/material.dart';

class SizeSelectionBottomSheet extends StatefulWidget {
  const SizeSelectionBottomSheet({super.key});

  @override
  State<SizeSelectionBottomSheet> createState() =>
      _SizeSelectionBottomSheetState();
}

class _SizeSelectionBottomSheetState extends State<SizeSelectionBottomSheet> {
  String? selectedSize;
  final List<String> sizes = ['XS', 'S', 'M', 'L', 'XL'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32.0),
          topRight: Radius.circular(32.0),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Drag Indicator
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              'Select size',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Size Options (Wrap)
            Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              alignment: WrapAlignment.center,
              children: sizes.map((size) {
                final isSelected = selectedSize == size;
                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedSize = size;
                    });
                  },
                  borderRadius: BorderRadius.circular(8.0),
                  child: Container(
                    width: 100, // Fixed width to resemble the grid-like mock
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFDB3022)
                          : Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFFDB3022)
                            : Colors.grey[300]!,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      size,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Size Info
            const Divider(height: 1),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 8.0),
              title: const Text('Size info', style: TextStyle(fontSize: 16)),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Navigate to size info or show dialog
              },
            ),
            const Divider(height: 1),
            const SizedBox(height: 24),

            // Add to Cart Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Pass the selected size back when popping the bottom sheet
                  Navigator.pop(context, selectedSize);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(
                    0xFFDB3022,
                  ), // App primary red color
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.0),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'ADD TO CART',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
