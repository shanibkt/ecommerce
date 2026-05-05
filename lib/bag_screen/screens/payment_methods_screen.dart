import 'package:ecommerce/bag_screen/screens/add_card_bottom_sheet_screen.dart';
import 'package:ecommerce/bag_screen/screens/shoping_address_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  List<Map<String, String>> cards = [
    {
      "number": "4242424242424242",
      "expiry": "12/28",
      "name": "Shanib",
      "cvv": "123",
    },
  ];

  void openAddCardSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => AddCardBottomSheet(
        onSave: (card) {
          setState(() {
            cards.add(card);
          });
        },
      ),
    );
  }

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
        title: const Text(
          "Payment Methods",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openAddCardSheet,
        child: const Icon(Icons.add),
      ),

      body: cards.isEmpty
          ? const Center(child: Text("No cards added"))
          : ListView.builder(
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                return Column(
                  children: [
                    if (index == 0)
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: const [
                            Text(
                              "Your payment cards",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    CreditCardWidget(
                      cardNumber: card["number"]!,
                      expiryDate: card["expiry"]!,
                      cardHolderName: card["name"]!,
                      cvvCode: card["cvv"]!,
                      showBackView: false,
                      obscureCardNumber: true,
                      obscureCardCvv: true,
                      isHolderNameVisible: true,
                      isSwipeGestureEnabled: true,
                      onCreditCardWidgetChange: (_) {},
                    ),
                  ],
                );
              },
            ),
    );
  }
}
