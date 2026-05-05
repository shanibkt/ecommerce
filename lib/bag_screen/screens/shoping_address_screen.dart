import 'package:ecommerce/bag_screen/screens/adding_shipping_address.dart';
import 'package:ecommerce/bag_screen/widgets/shipping_address_select_widget.dart';
import 'package:flutter/material.dart';

class ShopingAddressScreen extends StatelessWidget {
  const ShopingAddressScreen({super.key});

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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddingShippingAddress()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          ShippingAddressSelectWidget(title: 'Edit'),
          ShippingAddressSelectWidget(title: 'Edit'),
          ShippingAddressSelectWidget(title: 'Edit'),
        ],
      ),
    );
  }
}
