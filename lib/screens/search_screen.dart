import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';
import '../data/sample_data.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  final List<String> _recentSearches = SampleData.trendingSearches;
  List<Product> _searchResults = [];
  bool _hasSearched = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      _hasSearched = true;
      _searchResults = SampleData.products.where((p) =>
        p.name.toLowerCase().contains(query.toLowerCase()) ||
        p.brand.toLowerCase().contains(query.toLowerCase()) ||
        p.category.toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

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
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: AppTheme.primary),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onSubmitted: _performSearch,
                    decoration: InputDecoration(
                      hintText: 'SEARCH COLLECTIONS...',
                      hintStyle: GoogleFonts.manrope(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                      prefixIcon: const Icon(Icons.search, color: AppTheme.primary),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _hasSearched = false;
                            _searchResults = [];
                          });
                        },
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                if (!_hasSearched) ...[
                  Text(
                    'Recent Searches',
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _recentSearches.map((search) {
                      return GestureDetector(
                        onTap: () {
                          _searchController.text = search;
                          _performSearch(search);
                        },
                        child: Chip(
                          label: Text(
                            search,
                            style: GoogleFonts.manrope(fontSize: 12),
                          ),
                          backgroundColor: AppTheme.surfaceContainerLow,
                          side: BorderSide.none,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Trending Now',
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTrendingCard(
                    'Quiet Luxury',
                    'https://images.unsplash.com/photo-1434389677669-e08b4cac3105?w=800',
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSmallCard('Leather', 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=800'),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSmallCard('Knitwear', 'https://images.unsplash.com/photo-1576566588028-4147f3842f47?w=800'),
                      ),
                    ],
                  ),
                ] else if (_searchResults.isEmpty) ...[
                  Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 32),
                        const Icon(Icons.search_off, size: 64, color: AppTheme.secondary),
                        const SizedBox(height: 16),
                        Text(
                          'No products found',
                          style: GoogleFonts.manrope(fontSize: 16, color: AppTheme.secondary),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  Text(
                    '${_searchResults.length} Results',
                    style: GoogleFonts.epilogue(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 330,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: ProductCard(
                            product: _searchResults[index],
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/product-details',
                                arguments: _searchResults[index],
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  Widget _buildTrendingCard(String title, String imageUrl) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Curated List',
                  style: GoogleFonts.manrope(
                    fontSize: 10,
                    letterSpacing: 1,
                    color: Colors.white,
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.epilogue(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallCard(String title, String imageUrl) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLow,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              colorBlendMode: BlendMode.darken,
              color: Colors.black.withValues(alpha: 0.3),
            ),
          ),
          Center(
            child: Text(
              title,
              style: GoogleFonts.manrope(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}