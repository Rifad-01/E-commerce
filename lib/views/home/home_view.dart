import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:e_commerce/views/cart/cart_view.dart';
import 'package:e_commerce/views/wishlist/wishlist_view.dart';
import 'package:flutter/material.dart';

class ShopBody extends StatelessWidget {
  const ShopBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: const Text(
            'Shop',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => WishlistView(),)),
              icon: const Icon(Icons.favorite_border),
            ),
            IconButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CartView(),)),
              icon: const Icon(Icons.shopping_cart_outlined),
            ),
            SizedBox(width: 6,)
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SizedBox(height: 8),
                SearchBarRow(),
                SizedBox(height: 12),
                BannerCard(),
                SizedBox(height: 20),
                SectionTitle(title: 'Featured Categories'),
                FeaturedCategories(),
                SizedBox(height: 20),
                SectionTitle(title: 'Trending Products'),
                TrendingProducts(),
                SizedBox(height: 20),
                SectionTitle(title: 'Recently Viewed'),
                RecentlyViewed(),
                // TrendingProducts(),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SearchBarRow extends StatelessWidget {
  const SearchBarRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.white54),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Search for products',
                        style: TextStyle(color: Colors.white54),
                      ),
                    ),
                    Icon(Icons.mic_none, color: Colors.white54),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2B1A1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.filter_list, color: Colors.white70),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const ChipLabel(text: 'Sort', icon: Icons.swap_vert),
            const SizedBox(width: 8),
            const ChipLabel(text: 'Price', icon: Icons.arrow_drop_down),
          ],
        ),
      ],
    );
  }
}

class ChipLabel extends StatelessWidget {
  final String text;
  final IconData icon;
  const ChipLabel({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2B1A1E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.textLight),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: AppColors.textLight)),
        ],
      ),
    );
  }
}

class BannerCard extends StatelessWidget {
  const BannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: const Color(0xFF2E1A20),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Back to School',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textLight,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Get ready with 20% off school supplies.',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF77A9F8),
                  borderRadius: BorderRadius.circular(12),
                ),
                // Replace with Image.asset / Network when available
                child: const Center(
                  child: Icon(Icons.image, size: 56, color: Colors.white70),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 4),
      child: Text(
        title,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class FeaturedCategories extends StatelessWidget {
  const FeaturedCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      CategoryItem(title: 'Notebooks', icon: Icons.book),
      CategoryItem(title: 'Pens', icon: Icons.create),
      CategoryItem(title: 'Backpack', icon: Icons.backpack),
    ];

    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final it = items[index];
          return Column(
            children: [
              Container(
                width: 92,
                height: 76,
                decoration: BoxDecoration(
                  color: const Color(0xFFf0e6da),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Icon(it.icon, size: 34, color: Colors.black87),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: 92,
                child: Text(it.title, textAlign: TextAlign.center),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CategoryItem {
  final String title;
  final IconData icon;
  CategoryItem({required this.title, required this.icon});
}

class TrendingProducts extends StatelessWidget {
  const TrendingProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      Product(title: 'Spiral Notebook', price: '\$5.99'),
      Product(title: 'Gel Pens', price: '\$9.99'),
      Product(title: 'Laptop Backpack', price: '\$39.99'),
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemBuilder: (context, index) {
        final p = products[index];
        return ProductCard(product: p);
      },
    );
  }
}

class Product {
  final String title;
  final String price;
  Product({required this.title, required this.price});
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.image, size: 42, color: Colors.black38),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(product.price, style: const TextStyle(color: Colors.green)),
      ],
    );
  }
}

class RecentlyViewed extends StatelessWidget {
  const RecentlyViewed({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      Product(title: 'Scientific Calculator', price: '\$24.99'),
      Product(title: 'Calculus Textbook', price: '\$79.99'),
      Product(title: 'Scientific Calculator', price: '\$24.99'),
      Product(title: 'Calculus Textbook', price: '\$79.99'),
      Product(title: 'Scientific Calculator', price: '\$24.99'),
      Product(title: 'Calculus Textbook', price: '\$79.99'),
    ];

    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final it = items[index];
          return SizedBox(
            width: 160,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(Icons.image, size: 34, color: Colors.black38),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  it.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(it.price, style: const TextStyle(color: Colors.red)),
              ],
            ),
          );
        },
      ),
    );
  }
}
