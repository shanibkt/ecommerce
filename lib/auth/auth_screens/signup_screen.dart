import 'package:ecommerce/auth/auth_screens/login_screen.dart';
import 'package:ecommerce/auth/bloc/auth_bloc.dart';
import 'package:ecommerce/auth/widgets/login_button_widget.dart';
import 'package:ecommerce/auth/widgets/social_button_widget.dart';
import 'package:ecommerce/auth/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(width: 15),
                Text(
                  "Sign up",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 50),
            CustomTextField(hintText: "Name", controller: nameController),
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
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Text(
                    "Already have an account?",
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
                  ).showSnackBar(SnackBar(content: Text("Signup Successful")));
                } else if (state is AuthError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return CustomLoginButton(
                  text: "Sign Up",
                  isLoading: state is AuthLoading,
                  onPressed: () {
                    context.read<AuthBloc>().add(
                      SignupEvent(
                        emailController.text,
                        passwordController.text,
                      ),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 150),
            Text(
              "Or sign up with social account",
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
