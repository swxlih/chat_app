import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ProfileProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Map<String, dynamic>? _userData;
  bool _isLoading = true;
  String? _error;

  Map<String, dynamic>? get userData => _userData;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProfileProvider() {
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    try {
      _isLoading = true;
      

      // ✅ No null check needed since user is always logged in
      final user = _auth.currentUser!;

      final doc = await _firestore.collection("users").doc(user.uid).get();

      if (doc.exists) {
        _userData = doc.data() as Map<String, dynamic>;
      } else {
        _error = "User data not found";
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut(BuildContext context) async {
    await _auth.signOut();
    Navigator.pushReplacementNamed(context, "/login");
  }
}
