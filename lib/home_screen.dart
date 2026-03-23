import 'package:flutter/material.dart';

// Home Screen (Stateless because data is static for now)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // List of notes (temporary static data)
    List<String> notes = [
      "Study Flutter 💻",
      "Buy skincare 🧴",
      "Complete assignment 📚",
    ];

    return Scaffold(

      // Transparent so gradient container is visible
      backgroundColor: Colors.transparent,

      // Main container with gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xfffbc2eb), // light pink
              Color(0xfffda085), // peach pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [

              const SizedBox(height: 15), // Space at top

              // Screen title
              const Text(
                "My Notes 💗",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 15), // Space below title

              // List of notes
              Expanded(
                child: ListView.builder(
                  itemCount: notes.length, // Number of items
                  itemBuilder: (context, index) {

                    // Each note card
                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 15, vertical: 8),
                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9), // semi-transparent card
                        borderRadius: BorderRadius.circular(20), // rounded corners
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          )
                        ],
                      ),

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // Note text
                          Expanded(
                            child: Text(
                              notes[index], // Display note from list
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          // Arrow icon
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Colors.pink,
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // Floating Action Button to add new note
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        onPressed: () {
          // TODO: Navigate to Add Note Screen
        },
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}