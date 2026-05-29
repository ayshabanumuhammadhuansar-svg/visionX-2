import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CartService {
  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  String get uid =>
      FirebaseAuth.instance.currentUser!.uid;

  Future<void> addToCart(
      Map<String, dynamic> product) async {
    final cartRef = _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(product['name']);

    final doc = await cartRef.get();

    if (doc.exists) {
      await cartRef.update({
        'quantity': FieldValue.increment(1),
      });
    } else {
      await cartRef.set({
        'name': product['name'],
        'price': product['price'],
        'image': product['image'],
        'quantity': 1,
      });
    }
  }

  Stream<QuerySnapshot> getCartItems() {
    return _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .snapshots();
  }

  Future<void> removeFromCart(
      String productName) async {
    await _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .doc(productName)
        .delete();
  }

  Future<void> updateQuantity(
      String productName, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(productName);
    } else {
      await _db
          .collection('carts')
          .doc(uid)
          .collection('items')
          .doc(productName)
          .update({'quantity': quantity});
    }
  }

  Future<void> clearCart() async {
    final items = await _db
        .collection('carts')
        .doc(uid)
        .collection('items')
        .get();

    for (var doc in items.docs) {
      await doc.reference.delete();
    }
  }
}
