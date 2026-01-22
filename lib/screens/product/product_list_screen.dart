import 'package:flutter/material.dart';
import '../../data/product_data.dart';
import '../../widgets/product_tile.dart';

class ProductListScreen extends StatelessWidget {
  final String category;

  const ProductListScreen({super.key, required this.category});

  List<String> _possibleKeys(String raw) {
    final base = raw.toLowerCase().trim();

    return <String>[
      base,
      '${base}s',
      '${base}es',
      if (base == 'cupcake') 'cupcakes',
      if (base == 'cheesecake') 'cheesecakes',
      if (base == 'dessert') 'desserts',
      if (base == 'birthday') 'birthday',
      if (base == 'wedding') 'wedding',
    ].toSet().toList();
  }

  String _getCategoryTitle(String category) {
    final titles = {
      'birthday': 'Birthday Cakes',
      'wedding': 'Wedding Cakes',
      'cupcakes': 'Cupcakes',
      'cupcake': 'Cupcakes',
      'cheesecakes': 'Cheesecakes',
      'cheesecake': 'Cheesecakes',
      'desserts': 'Desserts',
      'dessert': 'Desserts',
    };

    return titles[category.toLowerCase()] ??
        category[0].toUpperCase() + category.substring(1) + ' Cakes';
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'birthday':
        return Icons.celebration_rounded;
      case 'wedding':
        return Icons.favorite_rounded;
      case 'cupcakes':
      case 'cupcake':
        return Icons.cake_rounded;
      case 'cheesecakes':
      case 'cheesecake':
        return Icons.icecream_rounded;
      case 'desserts':
      case 'dessert':
        return Icons.emoji_food_beverage_rounded;
      default:
        return Icons.cake_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final keys = _possibleKeys(category);

    List products = [];
    for (final k in keys) {
      final p = productCatalog[k];
      if (p != null && p.isNotEmpty) {
        products = p;
        break;
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getCategoryIcon(category),
                color: const Color(0xFFE91E63),
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              _getCategoryTitle(category),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF880E4F),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF880E4F),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: Color(0xFFE91E63),
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Search functionality
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.search_rounded, color: Color(0xFFE91E63)),
            ),
          ),
        ],
      ),
      body: products.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1F8),
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: Icon(
                      _getCategoryIcon(category),
                      size: 60,
                      color: const Color(0xFFE91E63),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'No ${_getCategoryTitle(category).toLowerCase()} available',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF880E4F),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Check back soon for fresh additions!',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF880E4F).withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Category Info Card
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFFFFF1F8),
                        const Color(0xFFFFC1E3).withOpacity(0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFFFC1E3),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getCategoryIcon(category),
                        color: const Color(0xFFE91E63),
                        size: 40,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${products.length} ${products.length == 1 ? 'item' : 'items'} available',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF880E4F),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getCategoryDescription(category),
                              style: TextStyle(
                                fontSize: 13,
                                color: const Color(0xFF880E4F).withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Products Grid
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return ProductTile(product: products[index]);
                    },
                  ),
                ),
              ],
            ),
    );
  }

  String _getCategoryDescription(String category) {
    switch (category.toLowerCase()) {
      case 'birthday':
        return 'Delicious cakes to celebrate special birthdays';
      case 'wedding':
        return 'Elegant cakes for your perfect wedding day';
      case 'cupcakes':
      case 'cupcake':
        return 'Sweet individual treats for every occasion';
      case 'cheesecakes':
      case 'cheesecake':
        return 'Creamy and rich cheesecake delights';
      case 'desserts':
      case 'dessert':
        return 'Assorted sweet treats and desserts';
      default:
        return 'Freshly baked delicious cakes';
    }
  }
}
