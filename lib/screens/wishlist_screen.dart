import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../providers/wishlist_provider.dart';
import '../providers/cart_provider.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          backgroundColor: AppTheme.background,
          title: Text(
            'ESTHÉTIQUE',
            style: GoogleFonts.epilogue(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 2,
              color: AppTheme.primary,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.shopping_bag_outlined, color: AppTheme.primary),
              onPressed: () {},
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Wishlist',
                  style: GoogleFonts.epilogue(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Consumer<WishlistProvider>(
                  builder: (context, wishlist, child) {
                    return Text(
                      '${wishlist.items.length} Items Saved',
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        color: AppTheme.secondary,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        Consumer<WishlistProvider>(
          builder: (context, wishlist, child) {
            if (wishlist.items.isEmpty) {
              return const SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_outline, size: 64, color: AppTheme.secondary),
                      SizedBox(height: 16),
                      Text(
                        'Your wishlist is empty',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Discover pieces that resonate with your style.',
                        style: TextStyle(color: AppTheme.secondary),
                      ),
                    ],
                  ),
                ),
              );
            }

            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.65,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = wishlist.items[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    '/product-details',
                                    arguments: product,
                                  );
                                },
                                child: Container(
                                  color: AppTheme.surfaceContainerLow,
                                  child: Image.network(
                                    product.images.first,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    wishlist.remove(product.id);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          product.name,
                          style: GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w600),
                          maxLines: 2,
                        ),
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: GoogleFonts.manrope(fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () {
                              context.read<CartProvider>().addItem(
                                product,
                                product.colors.first,
                                product.sizes.first,
                                1,
                              );
                              wishlist.remove(product.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Moved to cart')),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            child: Text(
                              'Move to Cart',
                              style: GoogleFonts.manrope(fontSize: 10, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  childCount: wishlist.items.length,
                ),
              ),
            );
          },
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }
}