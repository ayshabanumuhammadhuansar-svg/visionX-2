import 'package:flutter/material.dart';
import 'browse_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  int _selectedNav = 0;

  final List<String> categories = [
    'Trendy', 'Bridal', 'Wedding', 'Party', 'Office'
  ];
  final List<Map<String, String>> products = [
    {'name': 'BLONYX', 'price': '\$35', 'image': 'assets/img/blonyx.jpg', 'category': 'Trendy'},
    {'name': 'ELEGANT', 'price': '\$55', 'image': 'assets/img/elegant.jpg', 'category': 'Bridal'},
    {'name': 'SMILING', 'price': '\$25', 'image': 'assets/img/smiling.jpg', 'category': 'Wedding'},
    {'name': 'CHIC ELEGANCE', 'price': '\$56', 'image': 'assets/img/chic_elegance.jpg', 'category': 'Party'},
    {'name': 'GENTLE SMILE', 'price': '\$68', 'image': 'assets/img/gentle_smile.jpg', 'category': 'Office'},
    {'name': 'YOUNG WOMAN', 'price': '\$75', 'image': 'assets/img/young_woman.jpg', 'category': 'Trendy'},
    {'name': 'ELEGANT POSE', 'price': '\$80', 'image': 'assets/img/elegant_pose.jpg', 'category': 'Bridal'},
    {'name': 'YOUTHFUL ELEGANCE', 'price': '\$95', 'image': 'assets/img/youthful_elegance.jpg', 'category': 'Wedding'},
  ];

  List<Map<String, String>> get filteredProducts {
    if (_selectedCategory == 0) return products; // "Trendy" as "All" or just its own category
    String categoryName = categories[_selectedCategory];
    return products.where((p) => p['category'] == categoryName).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A2A),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset(
              'assets/img/logo.png',
              height: 32,
              errorBuilder: (_, __, ___) => const Icon(
                  Icons.remove_red_eye,
                  color: Color(0xFF00BFA5)),
            ),
            const SizedBox(width: 8),
            const Text(
              'VisionX',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const BrowseScreen()),
                );
              },
              child: Container(
                width: 100,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A3A),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: Colors.white24, width: 1),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search,
                        color: Colors.white54, size: 16),
                    SizedBox(width: 4),
                    Text(
                      'Search',
                      style: TextStyle(
                          color: Colors.white54, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Settings icon
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              child: const Icon(Icons.settings,
                  color: Colors.white54, size: 22),
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          // ── Category tabs ──
          Container(
            height: 40,
            color: const Color(0xFF00C853),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final bool isSelected = _selectedCategory == index;
                return GestureDetector(
                  onTap: () =>
                      setState(() => _selectedCategory = index),
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 4, vertical: 6),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white24
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ── Body ──
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  // ── Banner ──
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'NEW VISION',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 4,
                      ),
                    ),
                  ),

                  // ── Product Grid — 2 columns ──
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12),
                    child: filteredProducts.isEmpty
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.all(40),
                              child: Text(
                                'No products in this category',
                                style: TextStyle(color: Colors.white54),
                              ),
                            ),
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            itemCount: filteredProducts.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.78,
                            ),
                            itemBuilder: (context, index) {
                              final product = filteredProducts[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ProductDetailScreen(product: product),
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.center,
                            children: [
                              // Product image
                              Expanded(
                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.circular(10),
                                  child: Image.asset(
                                    product['image']!,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    errorBuilder:
                                        (_, __, ___) => Container(
                                      color: const Color(
                                          0xFF1A1A3A),
                                      child: const Icon(
                                          Icons.image,
                                          color: Colors.white24,
                                          size: 40),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              // Name
                              Text(
                                product['name']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              // Price
                              Text(
                                product['price']!,
                                style: const TextStyle(
                                  color: Color(0xFF00C853),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Bottom Navigation ──
      bottomNavigationBar: Container(
        color: const Color(0xFF0A0A2A),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navIcon(Icons.home, 0),
            _navIcon(Icons.search, 1),
            _navIcon(Icons.shopping_cart_outlined, 2),
            _navIcon(Icons.person_outline, 3),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(IconData icon, int index) {
    final bool isSelected = _selectedNav == index;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedNav = index);
        if (index == 1) {
          Navigator.push(context,
              MaterialPageRoute(
                  builder: (_) => const BrowseScreen()));
        } else if (index == 2) {
          Navigator.push(context,
              MaterialPageRoute(
                  builder: (_) => const CartScreen()));
        } else if (index == 3) {
          Navigator.push(context,
              MaterialPageRoute(
                  builder: (_) => const ProfileScreen()));
        }
      },
      child: Icon(
        icon,
        color: isSelected
            ? const Color(0xFF00C853)
            : Colors.white54,
        size: 26,
      ),
    );
  }
}
