import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/Auth/controller/login_provider.dart';
import 'package:flutterutils/Auth/controller/signup_provider.dart';
import 'package:flutterutils/chatpage/controller/chat_provider.dart';
import 'package:flutterutils/loginsection/view/SplashScreen.dart';
import 'package:flutterutils/profilepage/controller/profile_provider.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SignupProvider(),),
        ChangeNotifierProvider(create: (context) => LoginProvider(),),
        ChangeNotifierProvider(create: (context) => ChatProvider(),),
        ChangeNotifierProvider(create: (context) => ProfileProvider(),),
        
      ],
      child: ScreenUtilInit(
        designSize: Size(430, 932),
        minTextAdapt: true, 
        splitScreenMode: true,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Splashscreen(),
        ),
      ),
    );
  }
}