import 'package:flutter/material.dart';
import 'day_night.dart';
import 'star_rating.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    StarRatingPage(),
    DayNightPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          selectedItemColor: Colors.deepPurple,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.star),
              label: 'Star Rating',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.dark_mode),
              label: 'Day / Night',
            ),
          ],
        ),
      ),
    );
  }
}