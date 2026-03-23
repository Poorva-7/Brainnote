import 'package:flutter/material.dart';

// Add Note Screen class
class AddNoteScreen extends StatelessWidget {
  const AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Set the background color of the screen (light pink)
      backgroundColor: const Color(0xFFFCE4EC),

      // Top App Bar
      appBar: AppBar(
        title: const Text("Add Note"), // Title displayed in AppBar
      ),

      // Main body with padding
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Adds space around content
        child: Column(
          children: [

            // TextField for entering note title
            TextField(
              decoration: const InputDecoration(
                labelText: "Title", // Label for the input field
                border: OutlineInputBorder(), // Border style
              ),
            ),

            const SizedBox(height: 10), // Space between fields

            // TextField for entering note description
            TextField(
              maxLines: 5, // Allows multiple lines of text
              decoration: const InputDecoration(
                labelText: "Description", // Label for the input field
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20), // Space before button

            // Save button
            ElevatedButton(
              onPressed: () {
                // TODO: Add logic to save the note
              },
              child: const Text("Save"), // Button text
            ),

          ],
        ),
      ),
    );
  }
}