import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:e_commerce/views/wishlist/components/wishlist_item_card.dart';
import 'package:flutter/material.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          title: Text(
            "Wishlist",
            style: TextStyle(
              color: AppColors.textLight,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [Icon(Icons.more_vert, color: AppColors.textLight)],
        ),
        body: GridView.builder(
          itemCount: wishlistItems.length,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),

          itemBuilder: (context, index) {
            final items = wishlistItems[index];
            return WishlistItemCard(
              title: items.title,
              price: items.price,
              onMoveToCart: () {},
              onRemove: () {},
            );
          },
        ),
      ),
    );
  }
}

class WishlistItem {
  final String imageUrl;
  final String title;
  final String price;

  WishlistItem({
    required this.imageUrl,
    required this.title,
    required this.price,
  });
}

final List<WishlistItem> wishlistItems = [
  WishlistItem(
    imageUrl: 'assets/firebase.png',
    title: 'Firebase Integration',
    price: '\$39.99',
  ),
  WishlistItem(
    imageUrl: 'assets/ui_design.png',
    title: 'UI Design Template',
    price: '\$24.99',
  ),
  WishlistItem(
    imageUrl: 'assets/payment_gateway.png',
    title: 'Payment Gateway Setup',
    price: '\$49.99',
  ),
  WishlistItem(
    imageUrl: 'assets/api_integration.png',
    title: 'API Integration Module',
    price: '\$34.99',
  ),
  WishlistItem(
    imageUrl: 'assets/api_integration.png',
    title: 'API Integration Module',
    price: '\$34.99',
  ),
];
