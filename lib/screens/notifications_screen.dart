import 'package:flutter/material.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Text(
          'Notifications Screen',
          style: TextStyle(fontSize: 20, color: AppColors.textLight),
        ),
      ),
    );
  }
}
