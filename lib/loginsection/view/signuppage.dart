
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/Auth/controller/signup_provider.dart';
import 'package:flutterutils/themes/colors.dart';
import 'package:provider/provider.dart';

class Signuppage extends StatefulWidget {
  const Signuppage({super.key});

  @override
  State<Signuppage> createState() => _SignuppageState();
}

class _SignuppageState extends State<Signuppage> {
  // final _auth = FirebaseAuth.instance;
  // final _firestore = FirebaseFirestore.instance;
  bool _obscuretext = true;
  final _formkey = GlobalKey<FormState>();
  
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Future<void> _signup() async {
  //   if (_formkey.currentState!.validate()) {
  //     try {
  //       //  Create User with Email/Password

  //       await _auth
  //           .createUserWithEmailAndPassword(
  //             email: _emailController.text.trim(),
  //             password: _passwordController.text.trim(),
  //           )
  //           .then((UserCredential userCredential) async {
  //             await _firestore
  //                 .collection("users")
  //                 .doc(userCredential.user!.uid)
  //                 .set({
  //                   "uid": userCredential.user!.uid,
  //                   "name": _nameController.text.trim(),
  //                   "phone": _phoneController.text.trim(),
  //                   "email": _emailController.text.trim(),
  //                 })
  //                 .then((value) {
  //                   Navigator.pop(context);
  //                 });
  //           });
  //     } catch (e) {
  //       ScaffoldMessenger.of(
  //         context,
  //       ).showSnackBar(SnackBar(content: Text("Error: $e")));
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: 25.w, right: 20.w),

            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Center(
                    child: Text(
                      "Create Account",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 35.sp,
                      ),
                    ),
                  ),

                  Center(child: Text("Fill in your details to get started")),

                  SizedBox(height: 30.h),

                  // Name field
                  _buildTextField(
                    labelText: "Full Name",
                    controller: _nameController,
                    prefixIcon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Name is required";
                      }
                      return null;
                    },
                  ),

                  // Email field
                  _buildTextField(
                    labelText: "Email Address",
                    controller: _emailController,
                    prefixIcon: Icons.mail_outline,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email is required";
                      } else if (!RegExp(
                        r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$',
                      ).hasMatch(value)) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                  ),

                  // Phone field
                  _buildTextField(
                    labelText: "Phone Number",
                    controller: _phoneController,
                    prefixIcon: Icons.phone_outlined,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Phone number is required";
                      } else if (!RegExp(r'^\+?[0-9]{7,15}$').hasMatch(value)) {
                        return "Enter a valid phone number";
                      }
                      return null;
                    },
                  ),

                  // Password field
                  _buildTextField(
                    labelText: "Password",
                    controller: _passwordController,
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Password is required";
                      } else if (value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),

                  //confirm password field
                  _buildTextField(
                    labelText: "Confirm Password",
                    controller: TextEditingController(),
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please confirm your password";
                      } else if (value != _passwordController.text) {
                        return "Passwords do not match";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 33.h),

                  // Next Button
                  Padding(
                    padding: EdgeInsets.only(bottom: 30.h),
                    child: GestureDetector(
                      onTap: () {
                        context.read<SignupProvider>().signup(
                          emailController: _emailController.text,
                          passwordController: _passwordController.text,
                          nameController: _nameController.text,
                          phoneController: _phoneController.text,
                          context: context,
                        );
                      },
                      child: Container(
                        height: 50.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Center(
                          child: Text(
                            "Sign up",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Text("Already have an account?"),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(" Sign in"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String labelText,
    required TextEditingController controller,
    required IconData prefixIcon,
    bool isPassword = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.only(top: 15.h),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? _obscuretext : false,
        decoration: InputDecoration(
          prefixIcon: Icon(prefixIcon),
          labelText: labelText,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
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
          suffixIcon:
              isPassword
                  ? InkWell(
                    onTap: () {
                      setState(() {
                        _obscuretext = !_obscuretext;
                      });
                    },
                    child: Icon(
                      _obscuretext ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                  : null,
        ),
        validator: validator,
      ),
    );
  }
}
