import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/Auth/controller/login_provider.dart';
import 'package:flutterutils/loginsection/view/signuppage.dart';
import 'package:flutterutils/themes/colors.dart';
import 'package:provider/provider.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscuretext = true;

  // Future<void> login(BuildContext context) async {
  //   if (_formkey.currentState!.validate()) {
  //     try {
  //       await _auth
  //           .signInWithEmailAndPassword(
  //             email: _emailController.text.trim(),
  //             password: _passwordController.text.trim(),
  //           )
  //           .then((value) async {
  //             String uid = value.user!.uid;

  //             final prefs = await SharedPreferences.getInstance();
  //             await prefs.setString("userId", uid);

  //             Navigator.pushAndRemoveUntil(
  //               context,
  //               MaterialPageRoute(builder: (context) => BottomNav()),
  //               (route) => false,
  //             );
  //           });
  //     } catch (e) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Login failed: ${e.toString()}")),
  //       );
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 251, 251),

      body: Center(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: Form(
                key: _formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    SizedBox(height: 20.h),
                    Center(
                      child: Image.asset(
                        "assets/images/chat1.png",
                        height: 150.h,
                      ),
                    ),

                    SizedBox(height: 10.h),
                    Center(
                      child: Text(
                        "Welcome Back!",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 35.sp,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "Sign in to continue chatting with your friends",
                      ),
                    ),

                    SizedBox(height: 50.h),

                    // Email Field
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: Icon(Icons.mail_outline),
                        labelText: "Email Address",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            width: 1.5,
                          ), // default border color
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            width: 1.5,
                          ), // default border color
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 14.h,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return "Enter a valid email";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 15.h),

                    // Password Field
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscuretext,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              _obscuretext = !_obscuretext;
                            });
                          },
                          child: Icon(
                            _obscuretext
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                        prefixIcon: Icon(Icons.lock_outline),
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            width: 1.5,
                          ), // default border color
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            width: 1.5,
                          ), // default border color
                        ),

                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 14.h,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password is required";
                        }
                        if (value.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 20.h),

                    // Login Button
                    GestureDetector(
                      onTap: () {
                        if (_formkey.currentState!.validate()) {
                          context.read<LoginProvider>().login(
                            emailController: _emailController.text,
                            passwordController: _passwordController.text,
                            context: context,
                          );
                        }
                      },
                      child: Container(
                        height: 50.h,
                        width: 390.w,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Center(
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't you have an account? "),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Signuppage(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 38, 88, 130),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
