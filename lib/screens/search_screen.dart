import 'package:flutter/material.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Search',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // A simple search bar UI
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Search for tasks, projects...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'Search Screen',
                  style: TextStyle(fontSize: 20, color: AppColors.textLight),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
