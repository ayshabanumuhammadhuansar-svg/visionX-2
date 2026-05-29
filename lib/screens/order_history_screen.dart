import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/order_service.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderService orderService = OrderService();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A2A),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back,
              color: Colors.white),
        ),
        title: const Text(
          'My Orders',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: orderService.getOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                  color: Color(0xFF00C853)),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long,
                      color: Colors.white38,
                      size: 80),
                  SizedBox(height: 16),
                  Text('No orders yet',
                      style: TextStyle(
                          color: Colors.white54,
                          fontSize: 18)),
                ],
              ),
            );
          }

          final orders = snapshot.data!.docs;
          orders.sort((a, b) {
            final aData = a.data() as Map<String, dynamic>;
            final bData = b.data() as Map<String, dynamic>;
            final aTime = aData['createdAt'] as Timestamp?;
            final bTime = bData['createdAt'] as Timestamp?;
            if (aTime == null || bTime == null) return 0;
            return bTime.compareTo(aTime);
          });

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final data = orders[index].data()
                  as Map<String, dynamic>;
              final items =
                  (data['items'] as List<dynamic>?) ?? [];
              final delivery =
                  (data['deliveryDetails'] as Map<String, dynamic>?) ?? {};

              return Container(
                margin: const EdgeInsets.only(
                    bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A3A),
                  borderRadius:
                      BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        Text('Order #${index + 1}',
                            style: const TextStyle(
                              color:
                                  Color(0xFF00C853),
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.bold,
                            )),
                        Container(
                          padding: const EdgeInsets
                              .symmetric(
                              horizontal: 10,
                              vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green
                                .withOpacity(0.2),
                            borderRadius:
                                BorderRadius
                                    .circular(20),
                          ),
                          child: const Text(
                              'PENDING',
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 11,
                                fontWeight:
                                    FontWeight.bold,
                              )),
                        ),
                      ],
                    ),
                    const Divider(
                        color: Colors.white24),
                    ...items.map((item) => Padding(
                          padding: const EdgeInsets
                              .only(bottom: 6),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .spaceBetween,
                            children: [
                              Text(item['name'] ?? '',
                                  style: const TextStyle(
                                      color: Colors
                                          .white,
                                      fontSize: 13)),
                              Text(
                                  'x${item['quantity']} - \$${item['price']}',
                                  style: const TextStyle(
                                      color: Colors
                                          .white70,
                                      fontSize: 12)),
                            ],
                          ),
                        )),
                    const Divider(
                        color: Colors.white24),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        const Text('Total',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.bold,
                            )),
                        Text(
                            '\$${data['totalAmount']}',
                            style: const TextStyle(
                              color:
                                  Color(0xFF00C853),
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.bold,
                            )),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Color(0xFF00BFA5), size: 14),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${delivery['city'] ?? 'N/A'}, ${delivery['address'] ?? 'N/A'}',
                            style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.credit_card, color: Color(0xFF00BFA5), size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '${data['paymentMethod'] ?? 'N/A'}',
                          style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
