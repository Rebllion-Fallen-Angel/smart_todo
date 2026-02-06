import 'package:firebase_todo/pages/calendar.dart';
import 'package:firebase_todo/pages/home.dart';
import 'package:flutter/material.dart';

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [const HomePage(), const CalendarPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Keep the background consistent with the pages
      backgroundColor: Colors.grey[50],
      body: IndexedStack(
        index: _currentIndex, 
        children: _pages
      ),
      bottomNavigationBar: Container(
        // Adding a slight shadow and rounding to the top of the bar
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          // Modern Styling
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey[400],
          selectedFontSize: 12,
          unselectedFontSize: 12,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.check_circle_outline_rounded),
              ),
              activeIcon: Icon(Icons.check_circle_rounded),
              label: 'To-do',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.calendar_today_outlined),
              ),
              activeIcon: Icon(Icons.calendar_today_rounded),
              label: 'Calendar',
            ),
          ],
        ),
      ),
    );
  }
}