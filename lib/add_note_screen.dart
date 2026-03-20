import 'package:flutter/material.dart';

class AddNoteScreen extends StatelessWidget {
  const AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 💗 Background color (basic + allowed)
      backgroundColor: const Color(0xFFFCE4EC),

      appBar: AppBar(
        title: const Text("Add Note"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            // Title field
            TextField(
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // Description field
            TextField(
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Save button
            ElevatedButton(
              onPressed: () {
                // Save logic later
              },
              child: const Text("Save"),
            ),

          ],
        ),
      ),
    );
  }
}