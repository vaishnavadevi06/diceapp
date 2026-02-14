import 'package:flutter/material.dart';
import 'package:maydice/Homescreen.dart';
import 'package:maydice/clockscreen.dart';
import 'package:maydice/profilescreen.dart';
import 'package:maydice/shortscreen.dart';

class Dashboardscreen extends StatefulWidget {
  const Dashboardscreen({super.key});

  @override
  State<Dashboardscreen> createState() => _DashboardscreenState();
}

class _DashboardscreenState extends State<Dashboardscreen> {
  int selectedIndex = 0;
  List<Widget> screens = [
    Homescreen(),
    Shortscreen(),
    Clockscreen(),
    Profilescreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        
        onPressed: () {},
        child: Image.asset("Diceimage/meta.png", height: 40, width: 40),
      ),
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.green,
        showUnselectedLabels: true,
        currentIndex: selectedIndex,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HOME"),
          BottomNavigationBarItem(icon: Icon(Icons.ac_unit), label: "SHORTS"),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_alarm_outlined),
            label: "CLOCK",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_sharp),
            label: "PROFILE",
          ),
        ],
      ),
      body: screens[selectedIndex],
    );
  }
}
