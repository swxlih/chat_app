import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutterutils/loginsection/view/loginpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupProvider extends ChangeNotifier{

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> signup({
    required String emailController,
    required String passwordController,
    required String nameController,
    required String phoneController,
    required BuildContext context
  })async {

      try {
        //  Create User with Email/Password

        await _auth
            .createUserWithEmailAndPassword(
              email: emailController.trim(),
              password: passwordController.trim(),
            )
            .then((UserCredential userCredential) async {
              await _firestore
                  .collection("users")
                  .doc(userCredential.user!.uid)
                  .set({
                    "uid": userCredential.user!.uid,
                    "name": nameController.trim(),
                    "phone": phoneController.trim(),
                    "email": emailController.trim(),
                  })
                  .then((value) {
                    Navigator.pop(context);
                  });
            });
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    
  }


   Future<void> signout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => Loginpage()),
      (Route<dynamic> route) => false,
    );
  }


  
}