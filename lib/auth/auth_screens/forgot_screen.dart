import 'package:ecommerce/auth/widgets/login_button_widget.dart';
import 'package:ecommerce/auth/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: InkWell(
          child: Icon(Icons.arrow_back_ios, color: Colors.black),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 15),
          Row(
            children: [
              SizedBox(width: 15),
              Text(
                "Forgot password",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 100),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Please, enter your email address. You wil receive a link to create a new password via email.",
              ),
            ),
          ),
          CustomTextField(hintText: "Email", controller: emailController),
          SizedBox(height: 40),
          CustomLoginButton(text: "SEND", onPressed: () {}),
        ],
      ),
    );
  }
}
