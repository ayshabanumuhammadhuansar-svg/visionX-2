import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'browse_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import '../cart_data.dart';
import '../services/order_service.dart';
import '../services/cart_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedNav = 2;
  int _selectedPayment = -1; // -1 means none selected
  bool _isLoading = false;

  final List<String> paymentMethods = [
    'Cash On Delivery',
    'Credit / Debit Card',
    'Bank Payment',
  ];

  final _fullNameController = TextEditingController();
  final _address1Controller = TextEditingController();
  final _address2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _address1Controller.dispose();
    _address2Controller.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handlePayment() async {
    if (_fullNameController.text.isEmpty ||
        _address1Controller.text.isEmpty ||
        _cityController.text.isEmpty ||
        _zipController.text.isEmpty ||
        _phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required shipping details')),
      );
      return;
    }

    if (_selectedPayment == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Map current cart items to the format expected by OrderService
      final orderItems = CartManager.items.map((item) => {
        'name': item.name,
        'price': item.price,
        'quantity': item.quantity,
        'image': item.image,
      }).toList();

      final error = await OrderService().placeOrder(
        items: orderItems,
        fullName: _fullNameController.text.trim(),
        address: _address1Controller.text.trim(),
        city: _cityController.text.trim(),
        zip: _zipController.text.trim(),
        phone: _phoneController.text.trim(),
        paymentMethod: paymentMethods[_selectedPayment],
        totalAmount: CartManager.total,
      );

      if (mounted) {
        setState(() => _isLoading = false);
        if (error == null) {
          // Clear cart in Firebase and locally
          await CartService().clearCart();
          CartManager.items.clear();
          
          _showSuccessDialog();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Order failed: $error')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('An error occurred: $e')),
        );
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A3A),
        title: const Text(
          'Order Placed!',
          style: TextStyle(color: Color(0xFF00C853)),
        ),
        content: const Text(
          'Your order has been placed successfully.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            },
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF00C853)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),

      // ── AppBar ──
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A2A),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back,
              color: Colors.white),
        ),
        title: const Text(
          'Check Out screen',
          style: TextStyle(
              color: Colors.white54, fontSize: 14),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  // ── Delivery Address Card ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A3A),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        _inputField(
                          controller: _fullNameController,
                          hint: 'Full Name',
                        ),
                        const SizedBox(height: 10),
                        _inputField(
                          controller: _address1Controller,
                          hint: 'Address Line 1',
                        ),
                        const SizedBox(height: 10),
                        _inputField(
                          controller: _address2Controller,
                          hint: 'Address Line 2 (Optional)',
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: _inputField(
                                controller: _cityController,
                                hint: 'City',
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _inputField(
                                controller: _zipController,
                                hint: 'Zip code',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        _inputField(
                          controller: _phoneController,
                          hint: 'Phone Number',
                          keyboardType:
                              TextInputType.phone,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Payment Method ──
                  const Text(
                    'Payment method',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A3A),
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: List.generate(
                          paymentMethods.length, (index) {
                        final bool isSelected =
                            _selectedPayment == index;
                        return GestureDetector(
                          onTap: () => setState(() =>
                              _selectedPayment = index),
                          child: Container(
                            margin: const EdgeInsets.only(
                                bottom: 8),
                            padding:
                                const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14),
                            decoration: BoxDecoration(
                              color:
                                  const Color(0xFF0D0D1F),
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,
                              children: [
                                Text(
                                  paymentMethods[index],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                                Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.green
                                        : Colors.white24,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Order Total Card ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A3A),
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order Total',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _orderRow('SUB TOTAL', '\$${CartManager.subTotal}'),
                        _orderRow('SHIPPING', '\$110'),
                        _orderRow('DISCOUNT', '\$40'),
                        const Divider(
                            color: Colors.white24),
                        _orderRow('Total', '\$${CartManager.total}',
                            isBold: true),
                        const SizedBox(height: 16),

                        // PAY button — teal/green
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _handlePayment,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF00BFA5),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        12),
                              ),
                            ),
                            child: _isLoading 
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text(
                                  'PAY',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 4,
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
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

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: Colors.white38, fontSize: 13),
        filled: true,
        fillColor: const Color(0xFF0D0D1F),
        contentPadding: const EdgeInsets.symmetric(
            horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _orderRow(String label, String value,
      {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white70,
              fontSize: isBold ? 18 : 12,
              fontWeight: isBold
                  ? FontWeight.bold
                  : FontWeight.normal,
              letterSpacing: 1,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: isBold ? 18 : 12,
              fontWeight: isBold
                  ? FontWeight.bold
                  : FontWeight.normal,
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
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const BrowseScreen()));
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
