import 'package:flutter/material.dart';

// Profile Screen (Stateless because data is fixed for now)
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Center widget aligns all content in the middle of the screen
      body: Center(
        child: Column(

          // Aligns children vertically in the center
          mainAxisAlignment: MainAxisAlignment.center,

          children: const [

            // Profile icon (circular avatar)
            CircleAvatar(
              radius: 50, // Size of the circle
              backgroundColor: Colors.pink, // Background color
              child: Icon(
                Icons.person, // Person icon
                size: 50,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 10), // Space between icon and text

            // User name text
            Text(
              "Poorva",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}