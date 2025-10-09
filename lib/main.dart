import 'package:e_commerce/core/constants/app_providers.dart';
import 'package:e_commerce/firebase_options.dart';
import 'package:e_commerce/views/home/bottomNavbar.dart';
import 'package:e_commerce/views/home/home_view.dart';
import 'package:e_commerce/views/login/login_view.dart';
import 'package:e_commerce/views/login/signup_view.dart';
import 'package:e_commerce/views/login/welcome_view.dart';
// import 'package:e_commerce/views/login/signup_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MultiProvider(providers: appProviders, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: WelcomeScreen(),
      // home: Bottomnavbar(),
      // home: SignupScreen(),
      home: LoginView(),
    );
  }
}
