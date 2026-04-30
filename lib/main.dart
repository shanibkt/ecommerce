import 'package:ecommerce/auth/auth_screens/signup_screen.dart';
import 'package:ecommerce/auth/bloc/auth_bloc.dart';
import 'package:ecommerce/bottum_navigation/bottom_navigation_screen.dart';
import 'package:ecommerce/firebase_options.dart';
import 'package:ecommerce/home_screen/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Flutter Demo',
        theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(),
          useMaterial3: false,
          appBarTheme: AppBarTheme(backgroundColor: Colors.white),
          scaffoldBackgroundColor: Colors.white,
          // colorScheme: .fromSeed(seedColor: Colors.deepPurple)
        ),
        home: BottomNavigationScreen(),
      ),
    );
  }
}
