import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutterutils/Auth/controller/signup_provider.dart';
import 'package:flutterutils/profilepage/controller/profile_provider.dart';
import 'package:flutterutils/profilepage/view/changepassword.dart';
import 'package:flutterutils/themes/colors.dart';
import 'package:provider/provider.dart';

class ProfileSettingsPage extends StatefulWidget {
  @override
  _ProfileSettingsPageState createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
 
  
 @override
 void initState() {
  super.initState();
  setState(() {
     context.read<ProfileProvider>().fetchUserData();
  });
 }



  @override
   Widget build(BuildContext context) {
   final profileprovider = context.watch<ProfileProvider>();

    if (profileprovider.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (profileprovider.error != null) {
      return Scaffold(
        body: Center(child: Text("Error: ${profileprovider.error}")),
      );
    }

   final userData = profileprovider.userData!;
   

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Text("Profile",style: TextStyle(fontWeight: FontWeight.w500,fontSize: 25.sp),),
        centerTitle: true,
      ),
            

      body: Padding(
            padding:  EdgeInsets.all(16.w),
            child: ListView(
              children: [
                Center(
                  child: Column(
                    children: [
                       CircleAvatar(
                        backgroundColor: Color.fromARGB(255, 182, 237, 234),
                        radius: 46.r,
                        child: Text(userData['name'][0].toString().toUpperCase(),style: TextStyle(fontSize: 30.sp),),
                      ),
                       SizedBox(height: 10.h),
                      Text(
                        userData['name'],
                        style:  TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        userData['email'],
                        style:  TextStyle(color: const Color.fromARGB(255, 115, 115, 115)),
                      ),
                       SizedBox(height: 5.h),
                      Text(
                        userData['phone'],
                        style:  TextStyle(color: const Color.fromARGB(255, 115, 115, 115)),
                      ),

                       SizedBox(height: 25.h),

                      ElevatedButton(
                        onPressed: () {
                          // TODO: implement edit profile logic
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: const Color.fromARGB(255, 255, 255, 255),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                        ),
                        child: const Text("Edit Profile"),
                      ),
                       SizedBox(height: 35.h),
                    ],
                  ),
                ),

                _buildSectionTitle("Content"),
                InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) =>ChangePasswordPage(),));
                  },
                  child: _buildListTile("Change Password", Icons.password_sharp)),
                 SizedBox(height: 15.h),
                _buildSectionTitle("Preferences"),
                _buildListTile("Language", Icons.language, trailingText: "English"),
                _buildListTile("Notifications", Icons.notifications, trailingText: "Enabled"),
                _buildListTile("Theme", Icons.palette, trailingText: "Light"),
                 SizedBox(height: 20.h),
                _buildSectionTitle("Others"),
                _buildListTile("Invite", Icons.connect_without_contact),
                _buildListTile("Privacy", Icons.privacy_tip),
                _buildListTile("Help", Icons.help),
                _buildListTile("Logout", Icons.logout,onTap: () {
                  context.read<SignupProvider>().signout(context);
                },)    
              ],
            ),
          )
        
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding:  EdgeInsets.only(bottom: 19.h),
      child: Text(
        title,
        style:  TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 18.sp),
      ),
    );
  }

  Widget _buildListTile(String title, IconData icon, {String trailingText = "",VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(title),
      trailing: trailingText.isNotEmpty
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(trailingText),
                 Icon(Icons.arrow_forward_ios, size: 18.h),
              ],
            )
          :  Icon(Icons.arrow_forward_ios, size: 18.h),
      onTap: onTap
    );
  }
}