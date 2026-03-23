import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'add_note_screen.dart';
import 'profile_screen.dart';

// Entry point of the app
void main() {
  runApp(const MyApp());
}

// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      // Removes debug banner
      debugShowCheckedModeBanner: false,

      title: 'Notes App', // App title

      // App theme (primary color)
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),

      // First screen of the app
      home: const MainScreen(),
    );
  }
}

// Main screen with bottom navigation
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  // Keeps track of selected tab index
  int _currentIndex = 0;

  // List of screens for each tab
  final List<Widget> _screens = const [
    HomeScreen(),
    AddNoteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Displays the selected screen based on index
      body: _screens[_currentIndex],

      // Bottom navigation bar
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: _currentIndex, // Current selected tab

        // When user taps on a tab
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Update selected index
          });
        },

        // Colors for selected and unselected items
        selectedItemColor: const Color.fromARGB(255, 155, 98, 129),
        unselectedItemColor: Colors.grey,

        // Navigation items
        items: const [

          // Home tab
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),

          // Add Note tab
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add',
          ),

          // Profile tab
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}