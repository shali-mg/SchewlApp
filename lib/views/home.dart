import 'package:class1/views/courses.dart';
import 'package:class1/views/dashboard.dart';
import 'package:class1/views/mycourses.dart';
import 'package:class1/views/profile.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

var screens = [
  DashboardScreen(),
  CoursesScreen(),
  MyCoursesScreen(),
  ProfileScreen(),
];
int postion = 0;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.blueAccent,
        items: <Widget>[
          Icon(Icons.home, size: 30),
          Icon(Icons.list, size: 30),
          Icon(Icons.folder, size: 30),
          Icon(Icons.person, size: 30),
        ],
        onTap: (index) {
          setState(() {
            postion = index;
          });
        },
      ),
      body: screens[postion],
    );
  }
}
