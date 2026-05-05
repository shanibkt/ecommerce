import 'package:ecommerce/shop_screen/widget/view_all_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';

class AddCardBottomSheet extends StatefulWidget {
  final Function(Map<String, String>) onSave;

  const AddCardBottomSheet({super.key, required this.onSave});

  @override
  State<AddCardBottomSheet> createState() => _AddCardBottomSheetState();
}

class _AddCardBottomSheetState extends State<AddCardBottomSheet> {
  final formKey = GlobalKey<FormState>();

  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  void saveCard() {
    if (formKey.currentState!.validate()) {
      widget.onSave({
        "number": cardNumber,
        "expiry": expiryDate,
        "name": cardHolderName,
        "cvv": cvvCode,
      });

      Navigator.pop(context); // close sheet
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// 👇 Drag handle
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              height: 5,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            /// 💳 Preview
            CreditCardWidget(
              cardNumber: cardNumber,
              expiryDate: expiryDate,
              cardHolderName: cardHolderName,
              cvvCode: cvvCode,
              showBackView: isCvvFocused,
              obscureCardNumber: true,
              obscureCardCvv: true,
              isHolderNameVisible: true,
              isChipVisible: true,
              isSwipeGestureEnabled: true,
              onCreditCardWidgetChange: (_) {},
            ),

            /// 🧾 Form
            CreditCardForm(
              formKey: formKey,
              cardNumber: cardNumber,
              expiryDate: expiryDate,
              cardHolderName: cardHolderName,
              cvvCode: cvvCode,
              onCreditCardModelChange: (data) {
                setState(() {
                  cardNumber = data.cardNumber;
                  expiryDate = data.expiryDate;
                  cardHolderName = data.cardHolderName;
                  cvvCode = data.cvvCode;
                  isCvvFocused = data.isCvvFocused;
                });
              },
            ),

            /// 💾 Save
            GestureDetector(
              onTap: saveCard,
              child: ViewAllButtonWidget(text: "ADD CARD"),
            ),
          ],
        ),
      ),
    );
  }
}
