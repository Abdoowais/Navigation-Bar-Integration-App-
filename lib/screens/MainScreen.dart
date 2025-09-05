import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/Calculator.dart';
import 'package:flutter_application_1/screens/HomeScreen.dart';
import 'package:flutter_application_1/screens/LoginScreen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentindex = 0;
  List<Widget> screens = [LoginScreen(), HomeScreen(height: 150), Calculator()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff446cff),
      body: screens[currentindex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          currentindex = index;
          setState(() {});
        },
        currentIndex: currentindex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.login),
            label: "LoginScreen",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "HomeScreen"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: "Calculator",
          ),
        ],
      ),
    );
  }
}
