import 'package:flutter/material.dart';
import '../product/product_list_screen.dart';
import '../cart/cart_screen.dart'; // Add this import

// Product class
class Product {
  final String id;
  final String name;
  final int price;
  final String imageUrl;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

// Bakery products data - 2 products from each category
final Map<String, List<Product>> productCatalog = {
  "birthday": [
    Product(
      id: "cake01",
      name: "Chocolate Birthday Cake",
      price: 1570,
      imageUrl:
          "https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800&auto=format&fit=crop&q=60",
      category: "birthday",
    ),
    Product(
      id: "cake02",
      name: "Rainbow Sprinkle Cake",
      price: 1850,
      imageUrl:
          "https://images.unsplash.com/photo-1559620192-032c64bc86af?w-800&auto=format&fit=crop&q=60",
      category: "birthday",
    ),
  ],
  "wedding": [
    Product(
      id: "cake03",
      name: "Elegant Wedding Cake",
      price: 4500,
      imageUrl:
          "https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?w=800&auto=format&fit=crop&q=60",
      category: "wedding",
    ),
    Product(
      id: "cake04",
      name: "Classic Tiered Cake",
      price: 5200,
      imageUrl:
          "https://images.unsplash.com/photo-1505976378723-9726b54e9bb9?w=800&auto=format&fit=crop&q=60",
      category: "wedding",
    ),
  ],
  "cupcakes": [
    Product(
      id: "cake05",
      name: "Assorted Cupcakes Pack",
      price: 1200,
      imageUrl:
          "https://images.unsplash.com/photo-1574085733277-851d9d856a3a?w=800&auto=format&fit=crop&q=60",
      category: "cupcakes",
    ),
    Product(
      id: "cake06",
      name: "Vanilla Cream Cupcakes",
      price: 899,
      imageUrl:
          "https://images.unsplash.com/photo-1614707267537-b85aaf00c4b7?w=800&auto=format&fit=crop&q=60",
      category: "cupcakes",
    ),
  ],
  "cheesecakes": [
    Product(
      id: "cake07",
      name: "New York Cheesecake",
      price: 2200,
      imageUrl:
          "https://images.unsplash.com/photo-1533134242443-d4fd215305ad?w=800&auto=format&fit=crop&q=60",
      category: "cheesecakes",
    ),
    Product(
      id: "cake08",
      name: "Berry Cheesecake Slice",
      price: 450,
      imageUrl:
          "https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=800&auto=format&fit=crop&q=60",
      category: "cheesecakes",
    ),
  ],
  "desserts": [
    Product(
      id: "cake09",
      name: "Chocolate Brownie Box",
      price: 650,
      imageUrl:
          "https://images.unsplash.com/photo-1564355808539-22fda35db7aa?w=800&auto=format&fit=crop&q=60",
      category: "desserts",
    ),
    Product(
      id: "cake10",
      name: "Macarons Assortment",
      price: 950,
      imageUrl:
          "https://images.unsplash.com/photo-1569929238190-869826b1bb05?w=800&auto=format&fit=crop&q=60",
      category: "desserts",
    ),
  ],
};

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Helper function to get first 2 products from each category
  List<Product> getRecommendedProducts() {
    List<Product> recommended = [];
    final categories = [
      "birthday",
      "wedding",
      "cupcakes",
      "cheesecakes",
      "desserts",
    ];

    for (var category in categories) {
      final products = productCatalog[category];
      if (products != null && products.length >= 2) {
        recommended.addAll(products.take(2));
      }
    }

    return recommended;
  }

  @override
  Widget build(BuildContext context) {
    final recommendedProducts = getRecommendedProducts();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Bakeryance',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF880E4F),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF880E4F),
        elevation: 0,
        centerTitle: true,
        actions: [
          // Cart Icon Button - Now functional
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen()),
              );
            },
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: Color(0xFFE91E63),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Banner
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFFFF1F8),
                    const Color(0xFFFFC1E3).withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFC1E3).withOpacity(0.2),
                    blurRadius: 15,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Freshly Baked',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF880E4F),
                            height: 1.2,
                          ),
                        ),
                        Text(
                          'Delicious Cakes',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFE91E63),
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Order now for sweet moments!',
                          style: TextStyle(
                            fontSize: 14,
                            color: const Color(0xFF880E4F).withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.1),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.cake_rounded,
                      size: 50,
                      color: Color(0xFFE91E63),
                    ),
                  ),
                ],
              ),
            ),

            // Categories Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Browse Categories",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF880E4F),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Categories in a row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildCategoryButton(context, "Birthday", "birthday"),
                        const SizedBox(width: 8),
                        _buildCategoryButton(context, "Wedding", "wedding"),
                        const SizedBox(width: 8),
                        _buildCategoryButton(context, "Cupcakes", "cupcakes"),
                        const SizedBox(width: 8),
                        _buildCategoryButton(
                          context,
                          "Cheesecakes",
                          "cheesecakes",
                        ),
                        const SizedBox(width: 8),
                        _buildCategoryButton(context, "Desserts", "desserts"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Recommended Products Section
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 16, right: 16, top: 8),
                  child: Text(
                    "Fresh From Our Bakery",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF880E4F),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 270,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: recommendedProducts.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemBuilder: (context, index) {
                      final product = recommendedProducts[index];
                      return SizedBox(
                        width: 220,
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                child: SizedBox(
                                  height: 130,
                                  width: double.infinity,
                                  child: Image.network(
                                    product.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: const Color(0xFFFFF1F8),
                                        child: const Center(
                                          child: Icon(
                                            Icons.cake_rounded,
                                            color: Color(0xFFE91E63),
                                            size: 50,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),

                              // Product Details
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF880E4F),
                                        height: 1.2,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '৳${product.price}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFE91E63),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFF1F8),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: const Color(0xFFFFC1E3),
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        product.category.toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFE91E63),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Featured Section
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Why Choose Bakeryance?",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF880E4F),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _buildFeatureItem(
                            icon: Icons.local_fire_department_rounded,
                            text: 'Fresh Daily',
                            color: const Color(0xFFE91E63),
                          ),
                          const SizedBox(width: 16),
                          _buildFeatureItem(
                            icon: Icons.delivery_dining_rounded,
                            text: 'Fast Delivery',
                            color: const Color(0xFFE91E63),
                          ),
                          const SizedBox(width: 16),
                          _buildFeatureItem(
                            icon: Icons.eco_rounded,
                            text: 'Natural Ingredients',
                            color: const Color(0xFFE91E63),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton(
    BuildContext context,
    String label,
    String categoryId,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductListScreen(category: categoryId),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFFC1E3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFC1E3).withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF880E4F),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1F8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFFFC1E3).withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
