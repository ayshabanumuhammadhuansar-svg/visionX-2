import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth =
      FirebaseAuth.instance;
  final FirebaseFirestore _db =
      FirebaseFirestore.instance;

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final result = await _auth
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _db
          .collection('users')
          .doc(result.user!.uid)
          .set({
        'name': name,
        'email': email,
        'phone': phone,
        'createdAt': DateTime.now(),
      });

      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? get currentUser =>
      _auth.currentUser;
}
