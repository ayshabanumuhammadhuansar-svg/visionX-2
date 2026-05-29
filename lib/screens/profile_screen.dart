import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/profile_service.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';
import 'browse_screen.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'order_history_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedNav = 3;
  int _selectedColorIndex = 0;
  final ProfileService _profileService = ProfileService();

  void _showEditProfileDialog(String currentName, String currentPhone) {
    final nameController = TextEditingController(text: currentName);
    final phoneController = TextEditingController(text: currentPhone == 'N/A' ? '' : currentPhone);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A3A),
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Full Name',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF0D0D1F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Phone Number',
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF0D0D1F),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;
              Navigator.pop(context);
              final error = await _profileService.updateProfile(
                name: nameController.text.trim(),
                phone: phoneController.text.trim(),
              );
              if (error != null && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Update failed: $error')),
                );
              } else if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile updated successfully!')),
                );
              }
            },
            child: const Text('SAVE', style: TextStyle(color: Color(0xFF00C853), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Frame colors grid
  final List<Color> frameColors = [
    const Color(0xFF1A1A1A), // Matte Black
    const Color(0xFF4A4A4A), // Gunmetal
    const Color(0xFFC0C0C0), // Silver
    const Color(0xFFE5B80B), // Gold
    const Color(0xFFB76E79), // Rose Gold
    const Color(0xFF002366), // Royal Navy
    const Color(0xFF013220), // Forest Green
    const Color(0xFF8B4513), // Saddle Brown
    const Color(0xFF708090), // Slate Grey
    const Color(0xFF2F4F4F), // Dark Slate
    const Color(0xFFDAA520), // Goldenrod
    const Color(0xFF4B0082), // Indigo
    const Color(0xFF800000), // Maroon
    const Color(0xFF008080), // Teal
    const Color(0xFF3B3B3B), // Charcoal
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // ── Profile Header Card ──
                  StreamBuilder<DocumentSnapshot>(
                    stream: _profileService.getUserData(),
                    builder: (context, snapshot) {
                      // Fallback: read from FirebaseAuth directly
                      final authUser = FirebaseAuth.instance.currentUser;

                      String name = authUser?.displayName ?? authUser?.email?.split('@')[0] ?? 'USER';
                      String email = authUser?.email ?? 'N/A';
                      String phone = authUser?.phoneNumber ?? 'N/A';

                      // Override with Firestore data if available
                      if (snapshot.hasData && snapshot.data!.exists) {
                        final data = snapshot.data!.data() as Map<String, dynamic>;
                        name = data['name'] ?? name;
                        email = data['email'] ?? email;
                        phone = data['phone'] ?? phone;
                      }

                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A3A),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white12, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                              child: Text(
                                'MY PROFILE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00BFA5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.person, color: Colors.white, size: 40),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name.toUpperCase(),
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                      Text(
                                        email.toUpperCase(),
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                      Text(
                                        phone,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () => _showEditProfileDialog(name, phone),
                                icon: const Icon(Icons.edit, color: Color(0xFF00BFA5), size: 16),
                                label: const Text(
                                  'EDIT PROFILE',
                                  style: TextStyle(
                                    color: Color(0xFF00BFA5),
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Color(0xFF00BFA5)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // ── Glasses + Colors Row ──
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A3A),
                      borderRadius:
                          BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white12, width: 1),
                    ),
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        // Glasses product card
                        Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A0A2A),
                            borderRadius:
                                BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.white12,
                                width: 1),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              'assets/img/size.jpg',
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (_, __, ___) =>
                                      const Icon(
                                Icons.straighten,
                                color: Colors.white24,
                                size: 40,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Colors grid
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Frame Colors',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight:
                                      FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: List.generate(frameColors.length, (index) {
                                  final bool isSelected = _selectedColorIndex == index;
                                  return GestureDetector(
                                    onTap: () => setState(() => _selectedColorIndex = index),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: frameColors[index],
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected ? Colors.white : Colors.transparent,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Account Buttons ──
                  _menuButton('MY ORDER', onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              const OrderHistoryScreen()),
                    );
                  }),
                  const SizedBox(height: 10),
                  _menuButton('SAVED ADDRESS', onTap: () {}),
                  const SizedBox(height: 10),
                  _menuButton('PAYMENT METHOD', onTap: () {}),

                  const SizedBox(height: 20),

                  // Support label
                  const Text(
                    'Support',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ── Support Buttons ──
                  _menuButton('REWARDS POINT', onTap: () {}),
                  const SizedBox(height: 10),
                  _menuButton('SETTING', onTap: () {}),
                  const SizedBox(height: 10),

                  // Log Out
                  _menuButton(
                    'LOG OUT',
                    onTap: () async {
                      await AuthService().logout();
                      if (mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const LoginScreen(),
                          ),
                          (route) => false,
                        );
                      }
                    },
                    textColor: const Color(0xFFFF4081),
                    bgColor: const Color(0xFF1A1A3A),
                    hasBorder: true,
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

  Widget _menuButton(
    String label, {
    required VoidCallback onTap,
    Color textColor = Colors.white,
    Color bgColor = const Color(0xFF1A1A3A),
    bool hasBorder = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: hasBorder
                ? const Color(0xFFFF4081)
                : Colors.white12,
            width: hasBorder ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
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
