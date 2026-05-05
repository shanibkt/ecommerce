import 'dart:developer';

import 'package:ecommerce/auth/auth_screens/forgot_screen.dart';
import 'package:ecommerce/auth/bloc/auth_bloc.dart';
import 'package:ecommerce/auth/widgets/login_button_widget.dart';
import 'package:ecommerce/auth/widgets/social_button_widget.dart';
import 'package:ecommerce/auth/widgets/textfeild_widget.dart';
import 'package:ecommerce/home_screen/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        leading: InkWell(
          child: Icon(Icons.arrow_back_ios, color: Colors.black),
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(width: 15),
                Text(
                  "Login",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 50),
            CustomTextField(hintText: "Email", controller: emailController),
            CustomTextField(
              hintText: "Password",
              controller: passwordController,
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ForgotScreen()),
                    );
                  },
                  child: Text(
                    "Forgot your password",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                SvgPicture.asset("assets/icons/round-arrow.svg"),
                SizedBox(width: 10),
              ],
            ),
            SizedBox(height: 12),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthSuccess) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Login Successful")));
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (route) => false,
                  );
                } else if (state is AuthError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return CustomLoginButton(
                  text: "Login",

                  onPressed: () async {
                    context.read<AuthBloc>().add(
                      LoginEvent(emailController.text, passwordController.text),
                    );
                    log("Login clicked");
                  },
                  isLoading: state is AuthLoading,
                );
              },
            ),
            SizedBox(height: 150),
            Text(
              "Or Login with social account",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: .center,
              children: [
                SocialButtonWidget(
                  assets: "assets/icons/google.svg",
                  onPressed: () {},
                ),
                SizedBox(width: 17),
                SocialButtonWidget(
                  assets: "assets/icons/facebook.svg",
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
