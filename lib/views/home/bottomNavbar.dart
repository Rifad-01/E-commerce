import 'package:e_commerce/controllers/provider_functions.dart';
import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:e_commerce/views/cart/cart_view.dart';
import 'package:e_commerce/views/categories/categories_view.dart';
import 'package:e_commerce/views/home/home_view.dart';
import 'package:e_commerce/views/profile/profile_view.dart';
import 'package:e_commerce/views/wishlist/wishlist_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Bottomnavbar extends StatelessWidget {
  const Bottomnavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BottomNavProvider>(context);

    final List<Widget> pageList = [
      const ShopBody(),
      const CategoriesView(),
      const CartView(),
      const WishlistView(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: pageList[provider.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: AppColors.secondary,
        selectedItemColor: AppColors.appPink,
        onTap: provider.changeIndex,
        currentIndex: provider.currentIndex,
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
