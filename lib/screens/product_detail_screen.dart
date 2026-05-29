import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'browse_screen.dart';
import 'profile_screen.dart';
import 'home_screen.dart';
import '../cart_data.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, String> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedNav = 0;
  int _quantity = 1;
  int _currentImage = 0;

  late List<String> images;

  @override
  void initState() {
    super.initState();
    // Use the passed image as the first image and add some variations
    images = [
      widget.product['image']!,
      'assets/img/elegant.jpg',
      'assets/img/smiling.jpg',
      'assets/img/chic_elegance.jpg',
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),
      body: Column(
        children: [

          // ── Top image section ──
          Stack(
            children: [
              // Blue border image card
              Container(
                margin: const EdgeInsets.fromLTRB(16, 50, 16, 0),
                height: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF3D5AFE),
                    width: 2.5,
                  ),
                  color: const Color(0xFF1A1A3A),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: PageView.builder(
                    itemCount: images.length,
                    onPageChanged: (index) =>
                        setState(() => _currentImage = index),
                    itemBuilder: (context, index) {
                      return Image.asset(
                        images[index],
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFF1A1A3A),
                          child: const Icon(Icons.image,
                              color: Colors.white24, size: 60),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Back button
              Positioned(
                top: 54,
                left: 24,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white, size: 20),
                  ),
                ),
              ),
            ],
          ),

          // ── Product Info ──
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Dot indicators
                  Row(
                    children: List.generate(images.length, (index) {
                      return Container(
                        margin: const EdgeInsets.only(right: 5),
                        width: _currentImage == index ? 10 : 7,
                        height: _currentImage == index ? 10 : 7,
                        decoration: BoxDecoration(
                          color: _currentImage == index
                              ? const Color(0xFF00C853)
                              : Colors.white38,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 12),

                  // Brand
                  const Text(
                    'VisionX',
                    style: TextStyle(
                      color: Color(0xFF00C853),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),

                  // Product name
                  Text(
                    widget.product['name']!.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Price
                  Text(
                    widget.product['price']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Rating
                  Row(
                    children: [
                      ...List.generate(
                        5,
                        (i) => const Icon(Icons.star,
                            color: Color(0xFFD4A017), size: 18),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '5.0 (340 reviews)',
                        style: TextStyle(
                            color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Description
                  const Text(
                    'Crafted with premium materials, these eyeglasses offer the perfect blend of comfort, clarity, and style. Elevate your look with timeless clean and modern elegance.',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Quantity
                  Row(
                    children: [
                      const Text(
                        'Quality  ',
                        style: TextStyle(
                            color: Colors.white54, fontSize: 13),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (_quantity > 1)
                            setState(() => _quantity--);
                        },
                        child: const Text(
                          ' - ',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        ' $_quantity ',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      GestureDetector(
                        onTap: () => setState(() => _quantity++),
                        child: const Text(
                          ' +',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ADD CART button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        CartManager.addItem(
                          CartItem(
                            brand: 'VisionX',
                            name: widget.product['name']!,
                            price: int.parse(widget.product['price']!.replaceAll('\$', '')),
                            image: images[_currentImage],
                            quantity: _quantity,
                          ),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const CartScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00C853),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'ADD CART',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),

          // ── Bottom Navigation ──
          Container(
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
        ],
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
        } else if (index == 1) {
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
