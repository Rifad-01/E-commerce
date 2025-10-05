import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:e_commerce/views/cart/cart_view.dart';
import 'package:e_commerce/views/categories/categories_view.dart';
import 'package:e_commerce/views/home/home_view.dart';
import 'package:e_commerce/views/profile/profile_view.dart';
import 'package:e_commerce/views/wishlist/wishlist_view.dart';
import 'package:flutter/material.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int myIndex = 0;

  final List pageList = [
    ShopBody(),
    CategoriesView(),
    CartView(),
    WishlistView(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageList[myIndex],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: AppColors.secondary,
        selectedItemColor: AppColors.appPink,
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        currentIndex: myIndex,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps_outlined),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Wishlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
