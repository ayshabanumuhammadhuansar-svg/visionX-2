import 'package:flutter/material.dart';
import 'product_detail_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'home_screen.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => _BrowseScreenState();
}

class _BrowseScreenState extends State<BrowseScreen> {
  int _selectedNav = 1;
  String _searchQuery = '';
  final TextEditingController _searchController =
      TextEditingController();

  final List<Map<String, String>> products = [
    {'name': 'BLONYX', 'price': '\$35', 'image': 'assets/img/blonyx.jpg'},
    {'name': 'ELEGANT', 'price': '\$55', 'image': 'assets/img/elegant.jpg'},
    {'name': 'SMILING', 'price': '\$25', 'image': 'assets/img/smiling.jpg'},
    {'name': 'CHIC ELEGANCE', 'price': '\$55', 'image': 'assets/img/chic_elegance.jpg'},
    {'name': 'GENTLE SMILE', 'price': '\$68', 'image': 'assets/img/gentle_smile.jpg'},
    {'name': 'YOUNG WOMAN', 'price': '\$75', 'image': 'assets/img/young_woman.jpg'},
    {'name': 'ELEGANT POSE', 'price': '\$80', 'image': 'assets/img/elegant_pose.jpg'},
    {'name': 'YOUTHFUL ELEGANCE', 'price': '\$95', 'image': 'assets/img/youthful_elegance.jpg'},
    {'name': 'SUN LIGHT', 'price': '\$58', 'image': 'assets/img/sun_light.jpg'},
    {'name': 'BLONDE', 'price': '\$78', 'image': 'assets/img/blonde.jpg'},
    {'name': 'SOFT SMILE', 'price': '\$48', 'image': 'assets/img/soft_smile.jpg'},
    {'name': 'PURPLE SMILING', 'price': '\$107', 'image': 'assets/img/purple_smiling.jpg'},
    {'name': 'PINK SMILE', 'price': '\$89', 'image': 'assets/img/pink_smile.jpg'},
    {'name': 'GENTLE PINK', 'price': '\$45', 'image': 'assets/img/gentle_pink.jpg'},
  ];

  List<Map<String, String>> get filteredProducts {
    if (_searchQuery.isEmpty) return products;
    return products
        .where((p) => p['name']!
            .toLowerCase()
            .contains(_searchQuery.toLowerCase()))
        .toList();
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
              height: 28,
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
            child: SizedBox(
              width: 130,
              height: 36,
              child: TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(
                    color: Colors.white, fontSize: 13),
                onChanged: (value) =>
                    setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: const TextStyle(
                      color: Colors.white38, fontSize: 13),
                  prefixIcon: const Icon(Icons.search,
                      color: Colors.white38, size: 16),
                  filled: true,
                  fillColor: const Color(0xFF1A1A3A),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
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
                  color: Colors.white38, size: 22),
            ),
          ),
        ],
      ),

      // ── 2 column product grid ──
      body: filteredProducts.isEmpty
          ? const Center(
              child: Text(
                'No products found',
                style: TextStyle(
                    color: Colors.white54, fontSize: 16),
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              child: GridView.builder(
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
                          builder: (context) =>
                              ProductDetailScreen(product: product),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        // Product image
                        Expanded(
                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(12),
                            child: Image.asset(
                              product['image']!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder:
                                  (_, __, ___) => Container(
                                color: const Color(
                                    0xFF1A1A3A),
                                child: const Icon(
                                    Icons.remove_red_eye,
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
        if (index == 0) {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (_) => const HomeScreen()),
              (route) => false);
        } else if (index == 2) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const CartScreen()));
        } else if (index == 3) {
          Navigator.push(
              context,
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
