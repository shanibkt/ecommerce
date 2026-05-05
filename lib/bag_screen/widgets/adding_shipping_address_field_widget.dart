import 'package:flutter/material.dart';

class AddingShippingAddressFieldWidget extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const AddingShippingAddressFieldWidget({
    super.key,
    required this.hintText,
    required this.controller,
    this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1,
              spreadRadius: 1,
              offset: Offset(0, 0), // x, y
            ),
          ],
          borderRadius: BorderRadius.circular(5),
          color: Colors.white,
        ),
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: TextFormField(
            controller: controller,

            obscureText: isPassword,
            validator: validator,
            keyboardType: keyboardType,

            decoration: InputDecoration(
              border: InputBorder.none,
              labelText: hintText,
              labelStyle: TextStyle(color: Colors.grey),

              // 👇 Styling
              filled: true,
              fillColor: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
