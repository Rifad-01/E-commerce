import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("Shop", style: TextStyle(color: AppColors.textLight)),
        centerTitle: true,
        actions: [Icon(Icons.trolley,color: AppColors.textLight,), SizedBox(width: 10)],
      ),
      body: Center(
        child: Text("Shop Page", style: TextStyle(color: AppColors.textDark)),
      ),
    );
  }
}
