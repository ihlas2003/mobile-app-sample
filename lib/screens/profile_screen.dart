import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/wishlist_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: AppTheme.surfaceContainerLow,
                  child: const Icon(Icons.person, size: 48, color: AppTheme.secondary),
                ),
                const SizedBox(height: 16),
                Consumer<AuthProvider>(
                  builder: (context, auth, child) {
                    return Column(
                      children: [
                        Text(
                          auth.user?.name ?? 'Guest User',
                          style: GoogleFonts.epilogue(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          auth.user?.email ?? 'guest@esthetique.com',
                          style: GoogleFonts.manrope(
                            fontSize: 14,
                            color: AppTheme.secondary,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: Consumer<AuthProvider>(
                        builder: (context, auth, child) {
                          return Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceContainerLow,
                            ),
                            child: Column(
                              children: [
                                Text('${auth.orders.length}', style: GoogleFonts.epilogue(fontSize: 24, fontWeight: FontWeight.w600)),
                                Text('Orders', style: GoogleFonts.manrope(fontSize: 12)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Consumer<WishlistProvider>(
                        builder: (context, wishlist, child) {
                          return Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceContainerLow,
                            ),
                            child: Column(
                              children: [
                                Text('${wishlist.items.length}', style: GoogleFonts.epilogue(fontSize: 24, fontWeight: FontWeight.w600)),
                                Text('Wishlist', style: GoogleFonts.manrope(fontSize: 12)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _buildMenuItem(Icons.shopping_bag_outlined, 'My Orders', () {
                  Navigator.pushNamed(context, '/order-history');
                }),
                _buildMenuItem(Icons.favorite_outline, 'Wishlist', () {
                  Navigator.pushNamed(context, '/wishlist');
                }),
                _buildMenuItem(Icons.settings_outlined, 'Settings', () {}),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      context.read<AuthProvider>().logout();
                      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.error,
                      side: const BorderSide(color: AppTheme.error),
                    ),
                    child: Text(
                      'Logout',
                      style: GoogleFonts.manrope(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.manrope(fontSize: 14),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.secondary),
          ],
        ),
      ),
    );
  }
}