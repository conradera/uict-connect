import 'package:flutter/material.dart';
import 'package:uict_connect/utils/app_theme.dart';

class MarketplaceScreen extends StatefulWidget {
  const MarketplaceScreen({super.key});

  @override
  State<MarketplaceScreen> createState() => _MarketplaceScreenState();
}

class _MarketplaceScreenState extends State<MarketplaceScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Services',
    'Retail',
    'Tech',
    'Books',
    'Creative',
    'Food',
  ];

  final List<_ListingItem> _listings = [
    _ListingItem(
      title: 'Laptop Repair Services',
      price: '50,000 UGX',
      seller: 'James Otim',
      category: 'Tech',
      icon: Icons.laptop_mac,
      color: AppColors.primaryBlue,
    ),
    _ListingItem(
      title: 'Programming Tutoring',
      price: '30,000 UGX/hr',
      seller: 'Grace Achieng',
      category: 'Services',
      icon: Icons.code,
      color: AppColors.accentGreen,
    ),
    _ListingItem(
      title: 'Data Science Textbook',
      price: '75,000 UGX',
      seller: 'Sarah N.',
      category: 'Books',
      icon: Icons.menu_book,
      color: AppColors.gold,
    ),
    _ListingItem(
      title: 'Custom T-Shirt Printing',
      price: '25,000 UGX',
      seller: 'UICT Merch',
      category: 'Creative',
      icon: Icons.palette,
      color: Colors.deepPurple,
    ),
    _ListingItem(
      title: 'Fresh Rolex & Chapati',
      price: '3,000 UGX',
      seller: 'Mama Rose',
      category: 'Food',
      icon: Icons.restaurant,
      color: Colors.orange,
    ),
    _ListingItem(
      title: 'Web Development',
      price: '200,000 UGX',
      seller: 'DevHub UICT',
      category: 'Tech',
      icon: Icons.web,
      color: AppColors.lightBlue,
    ),
  ];

  List<_ListingItem> get _filteredListings {
    if (_selectedCategory == 'All') return _listings;
    return _listings.where((l) => l.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Marketplace'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCategoryChips(),
          Expanded(
            child: _buildListingsGrid(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Post Listing coming soon!')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: isSelected,
            onSelected: (_) {
              setState(() => _selectedCategory = category);
            },
            selectedColor: AppColors.primaryBlue,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            backgroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            side: BorderSide(
              color: isSelected ? AppColors.primaryBlue : AppColors.divider,
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }

  Widget _buildListingsGrid() {
    final items = _filteredListings;
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.storefront_outlined,
                size: 64, color: AppColors.textHint),
            const SizedBox(height: 12),
            Text(
              'No listings in this category',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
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
        childAspectRatio: 0.68,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return _buildListingCard(items[index]);
      },
    );
  }

  Widget _buildListingCard(_ListingItem item) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  item.color.withOpacity(0.15),
                  item.color.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Icon(item.icon, size: 40, color: item.color),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.price,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'by ${item.seller}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Contacting ${item.seller}...'),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        textStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Contact Seller'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ListingItem {
  final String title;
  final String price;
  final String seller;
  final String category;
  final IconData icon;
  final Color color;

  const _ListingItem({
    required this.title,
    required this.price,
    required this.seller,
    required this.category,
    required this.icon,
    required this.color,
  });
}
