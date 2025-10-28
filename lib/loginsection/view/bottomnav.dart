import 'package:flutter/material.dart';
import 'package:flutterutils/chatpage/view/chat.dart';
import 'package:flutterutils/loginsection/view/search.dart';
import 'package:flutterutils/profilepage/view/profilepage.dart';
import 'package:flutterutils/themes/colors.dart';


class BottomNav extends StatefulWidget { 
  const BottomNav({super.key});


  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  int _selectedIndex=0;
  
  

  ontap(index){
    setState(() {
      _selectedIndex=index;
    });
  }


 List<Widget> get screens => [
        const Chat(), 
        Search(),
         ProfileSettingsPage()
    ];  

  @override 
  Widget build(BuildContext context) {
        return Scaffold(
      body:screens[_selectedIndex] ,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (value) {
          ontap(value);
        },
        
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
         
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        selectedItemColor:Color.fromARGB(237, 6, 244, 54),
        unselectedItemColor: Colors.white,
        showUnselectedLabels:true,
        backgroundColor: AppColors.primaryColor,
        
      ),
    );
  }
}