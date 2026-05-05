import 'package:ecommerce/bag_screen/screens/payment_success.dart';
import 'package:ecommerce/bag_screen/screens/shoping_address_screen.dart';
import 'package:ecommerce/bag_screen/widgets/adding_shipping_address_field_widget.dart';
import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';

class AddingShippingAddress extends StatelessWidget {
  final fullnameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipcodeController = TextEditingController();
  final countryController = TextEditingController();
  AddingShippingAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          child: Icon(Icons.arrow_back_ios, color: Colors.black),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Shipping Addresses",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            AddingShippingAddressFieldWidget(
              hintText: "Full name",
              controller: fullnameController,
            ),
            AddingShippingAddressFieldWidget(
              hintText: "Address",
              controller: fullnameController,
            ),
            AddingShippingAddressFieldWidget(
              hintText: "City",
              controller: fullnameController,
            ),
            AddingShippingAddressFieldWidget(
              hintText: "State/Province/Region",
              controller: fullnameController,
            ),
            AddingShippingAddressFieldWidget(
              hintText: "Zip Code (Postal Code)",
              controller: fullnameController,
            ),
            AddingShippingAddressFieldWidget(
              hintText: "Country",
              controller: fullnameController,
            ),
            GestureDetector(
              child: ViewAllButtonWidget(text: "SAVE ADDRESS"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
