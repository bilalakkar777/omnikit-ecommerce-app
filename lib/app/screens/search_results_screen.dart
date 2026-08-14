import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../ecommerce_theme.dart';
import '../ecommerce_data.dart';
import '../widgets/product_card.dart';

/// Search Results Screen with history and trending
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _filteredProducts = [];
  bool _showSuggestions = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredProducts = [];
        _showSuggestions = true;
      });
      return;
    }

    // Add to recent searches
    if (!SearchHistory.recentSearches.contains(query)) {
      SearchHistory.recentSearches.insert(0, query);
      if (SearchHistory.recentSearches.length > 5) {
        SearchHistory.recentSearches.removeLast();
      }
    }

    setState(() {
      _showSuggestions = false;
      _filteredProducts = EcommerceData.products
          .where(
            (p) =>
                p.name.toLowerCase().contains(query.toLowerCase()) ||
                p.category.toLowerCase().contains(query.toLowerCase()) ||
                p.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EcommerceTheme.background,
      appBar: AppBar(
        backgroundColor: EcommerceTheme.primary,
        foregroundColor: Colors.white,
        title: TextField(
          controller: _searchController,
          autofocus: true,
          style: GoogleFonts.poppins(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Search products...',
            hintStyle: GoogleFonts.poppins(color: Colors.white70),
            border: InputBorder.none,
          ),
          onSubmitted: _performSearch,
          onChanged: (value) {
            if (value.isEmpty) {
              setState(() => _showSuggestions = true);
            }
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _performSearch(_searchController.text),
          ),
        ],
      ),
      body: _showSuggestions ? _buildSuggestions() : _buildResults(),
    );
  }

  Widget _buildSuggestions() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recently Viewed
          if (SearchHistory.recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Searches',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: EcommerceTheme.textDark,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() => SearchHistory.recentSearches.clear());
                  },
                  child: Text(
                    'Clear',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: EcommerceTheme.textMuted,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: SearchHistory.recentSearches.map((search) {
                return ActionChip(
                  avatar: const Icon(Icons.history, size: 16),
                  label: Text(search),
                  onPressed: () {
                    _searchController.text = search;
                    _performSearch(search);
                  },
                  backgroundColor: EcommerceTheme.surface,
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 13,
                    color: EcommerceTheme.textDark,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
          ],

          // Trending Searches
          Text(
            'Trending Searches',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: EcommerceTheme.textDark,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: SearchHistory.trendingSearches.map((search) {
              return ActionChip(
                avatar: Icon(
                  Icons.trending_up,
                  size: 16,
                  color: EcommerceTheme.primary,
                ),
                label: Text(search),
                onPressed: () {
                  _searchController.text = search;
                  _performSearch(search);
                },
                backgroundColor: EcommerceTheme.primary.withValues(alpha: 0.1),
                labelStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  color: EcommerceTheme.textDark,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_filteredProducts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: EcommerceTheme.textMuted),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: EcommerceTheme.textMuted,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: _filteredProducts.length,
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
        return ProductCard(
          product: product,
          onTap: () {
            Navigator.pushNamed(context, '/product', arguments: product);
          },
          onFavorite: () {},
        );
      },
    );
  }
}
