// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutterutils/loginsection/view/chat.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';

// class Otp extends StatefulWidget {
//   final String phone;


//    Otp({super.key,required this.phone});

//   @override
//   State<Otp> createState() => _OtpState();
// }

// class _OtpState extends State<Otp> {
//    final FirebaseAuth _auth = FirebaseAuth.instance;
//   String verificationId = "";
//   TextEditingController _otpController = TextEditingController();
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//    _verifyPhone();
//   }

//   void _verifyPhone() async {
//     await _auth.verifyPhoneNumber(
//       phoneNumber: widget.phone,
//       verificationCompleted: (PhoneAuthCredential credential) async {
//         await _auth.currentUser!.linkWithCredential(credential);
//         _goToHome();
//       },
//       verificationFailed: (FirebaseAuthException e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: ${e.message}")),
//         );
//       },
//       codeSent: (String verId, int? resendToken) {
//         setState(() {
//           verificationId = verId;
//         });
//       },
//       codeAutoRetrievalTimeout: (String verId) {
//         verificationId = verId;
//       },
//     );
//   }

//   void _verifyOtp() async {
//     final credential = PhoneAuthProvider.credential(
//       verificationId: verificationId,
//       smsCode: _otpController.text.trim(),
//     );

//     try {
//       await _auth.currentUser!.linkWithCredential(credential);
//       _goToHome();
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Invalid OTP")),
//       );
//     }
//   }

//   void _goToHome() {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) =>  Chat()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar( 
//         backgroundColor: Colors.white,
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           SizedBox(height: 50.h),

//           // Title
//           Text(
//             "Enter Your Verification\nCode",
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 25.sp,
//             ),
//           ),

//           SizedBox(height: 30.h),

//           // OTP Fields
//           Padding(
//             padding:  EdgeInsets.all(8.w),
//             child: Container(
//               child: PinCodeTextField(
//                 controller: _otpController,
//                 appContext: context,
//                length: 6,
//                cursorHeight: 19.h,
//                enableActiveFill: true,
//                textStyle: TextStyle(fontSize: 20.sp,),
//                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                pinTheme: PinTheme(
//                 shape: PinCodeFieldShape.box,
//                 fieldWidth: 50.w,
//                 inactiveColor: Colors.grey,
//                 inactiveFillColor: Colors.white,
                
//                 activeFillColor: Colors.white,
//                 selectedFillColor: Colors.white,
//                 borderWidth: 1,
//                 borderRadius: BorderRadius.circular(7)
//                              ),
            
//                )
            
//             ),
//           ),

//           const Spacer(),

//           // Verify Button
//           Padding(
//             padding: EdgeInsets.only(bottom: 30.h),
//             child: GestureDetector(
//               onTap: _verifyOtp,
//               child: Container(
//                 height: 50.h,
//                 width: 390.w,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFE6446E),
//                   borderRadius: BorderRadius.circular(50),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "Verify",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
