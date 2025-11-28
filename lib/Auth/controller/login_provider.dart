import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutterutils/loginsection/view/bottomnav.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginProvider extends ChangeNotifier {

  final FirebaseAuth _auth = FirebaseAuth.instance;



 Future<void> login({
  required String emailController,
  required String passwordController,
 required BuildContext context

}) async {
    
      try {
        await _auth
            .signInWithEmailAndPassword(
              email: emailController.trim(),
              password: passwordController.trim(),
            )
             
              .then((value) async {
              String uid = value.user!.uid;

              final prefs = await SharedPreferences.getInstance();
              await prefs.setString("userId", uid);

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => BottomNav()),
                (route) => false,
              );
            });
         } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Login failed: ${e.toString()}")),
      );
    }  
  }
}