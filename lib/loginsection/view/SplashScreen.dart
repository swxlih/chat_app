import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/loginsection/view/bottomnav.dart';
import 'package:flutterutils/loginsection/view/loginpage.dart';
import 'package:flutterutils/themes/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

 @override
  void initState() {
    super.initState();

    // Navigate to HomeScreen after 3 seconds
    Timer(Duration(seconds: 3), () async{

     final prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userId");
      
      if(userId!=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BottomNav(),));
      } else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Loginpage(),));
      }

      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor, // Background color for the splash screen
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Add your logo or image here
            Image.asset("assets/images/chat2.png",height: 200.h,),
            
            Text(
              "Chat App",
              style: TextStyle(
                color: Colors.white,
                fontSize: 30.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}