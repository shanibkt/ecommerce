import 'package:ecommerce/bottum_navigation/bottom_navigation_screen.dart';
import 'package:flutter/material.dart';

class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final IconData icon;
  final VoidCallback? onSearch;
  const AppbarWidget({
    super.key,
    required this.text,
    required this.icon,
    this.onSearch,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      leading: InkWell(
        child: Icon(Icons.arrow_back, color: Colors.black),
        onTap: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => BottomNavigationScreen()),
            (route) => false,
          );
        },
      ),
      title: Center(
        child: Text(text, style: const TextStyle(color: Colors.black)),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: InkWell(
            child: Icon(icon, color: Colors.black, size: 28),
            onTap: onSearch,
          ),
        ),
      ],
    );
  }
}
