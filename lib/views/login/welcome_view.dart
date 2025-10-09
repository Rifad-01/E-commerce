import 'package:e_commerce/views/home/bottomNavbar.dart';
import 'package:e_commerce/views/home/home_view.dart';
import 'package:e_commerce/views/login/login_view.dart';
import 'package:e_commerce/views/login/signup_view.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1B22),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Icon(
                Icons.shopping_cart,  
                size: 100,
                color: Color(0xFFB01E5D),
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome to\nCampusCart',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Your one-stop shop for campus essentials.\nGet everything you need, delivered right to\nyour dorm.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const Spacer(flex: 1),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.email, color: Colors.white),
                  label: const Text(
                    'Continue with Google',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen(),));
                  },
                  icon: const Icon(Icons.email, color: Colors.white),
                  label: const Text(
                    'Email Sign-in',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(
                      0xFFB01E5D,
                    ), // Pink button color
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              // const SizedBox(height: 35),
              const Spacer(),

              const Text(
                '© 2024 CampusCart. All rights reserved.',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              // const Spacer(),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
