import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center( // 👈 ye pura content center me laata hai
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // 👈 vertical center
          children: const [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.pink,
              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),

            SizedBox(height: 10),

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