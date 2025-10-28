// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutterutils/loginsection/view/loginpage.dart';

// class Splash extends StatelessWidget {
//   const Splash({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background
//           Container(
//             width: double.infinity,
//             height: double.infinity,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: AssetImage("assets/images/couples.png"),
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ),
//           // Foreground Content
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Headline
//               Padding(
//                 padding: EdgeInsets.only(left: 70.w, top: 170.h),
//                 child: Text(
//                   "Connect. Meet. Love.\n    With Fliq Dating",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 30.sp,
//                   ),
//                 ),
//               ),
//               const Spacer(), //  pushes buttons to the bottom
//               // Google Button
//               _buildButton(
//                 bgColor: Colors.white,
//                 icon: Image.asset(
//                   "assets/images/google_icon.webp",
//                   height: 25.h,
//                 ),
//                 text: "Sign in with Google",
//                 textColor: Colors.black87,
//               ),
//               SizedBox(height: 16.h),
//               // Facebook Button
//               _buildButton(
//                 bgColor: const Color(0xFF3B5998),
//                 icon: Image.asset(
//                   "assets/images/facebook.png",
//                   height: 25.h,
//                 ),
//                 text: "Sign in with Facebook",
//                 textColor: Colors.white,
//               ),

//               SizedBox(height: 16.h),

//               // Phone Button
//               GestureDetector(
//                 onTap: () {
//                   print("object");
//                   Navigator.push(context, MaterialPageRoute(builder: (context) => Loginpage(),));
//                 },
//                 child: _buildButton(
//                   bgColor: const Color(0xFFE6446E),
//                   icon: const Icon(Icons.phone, color: Colors.white),
//                   text: "Sign in with Phone Number",
//                   textColor: Colors.white,
//                 ),
//               ),

//               SizedBox(height: 40.h), // bottom spacing
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildButton({
//     required Color bgColor,
//     required Widget icon,
//     required String text,
//     required Color textColor,
//   }) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 20.w),
//       child: Container(
//         height: 60.h,

//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: bgColor,
//           borderRadius: BorderRadius.circular(40),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             icon,
//             SizedBox(width: 10.w),
//             Text(
//               text,
//               style: TextStyle(
//                 color: textColor,
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }