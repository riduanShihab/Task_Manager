import 'package:flutter/material.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          // --- Profile Header ---
          Column(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.primaryPurple,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 16),
              Text(
                'Hello, Prashanta!', // Using the name from the design
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              Text(
                'Have a nice day.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: 30),
          const Divider(thickness: 1, indent: 20, endIndent: 20),

          // --- Menu Items ---
          _buildProfileMenuItem(
            context,
            icon: Icons.person_outline,
            title: 'My Account',
            onTap: () {
              // TODO: Navigate to Account Details
            },
          ),
          _buildProfileMenuItem(
            context,
            icon: Icons.settings_outlined,
            title: 'Settings',
            onTap: () {
              // TODO: Navigate to Settings
            },
          ),
          _buildProfileMenuItem(
            context,
            icon: Icons.help_outline,
            title: 'Help Center',
            onTap: () {
              // TODO: Navigate to Help Center
            },
          ),
          _buildProfileMenuItem(
            context,
            icon: Icons.logout,
            title: 'Log Out',
            isDestructive: true, // Make it red
            onTap: () {
              // TODO: Handle Log Out
            },
          ),
        ],
      ),
    );
  }

  // Helper widget for a single menu item
  Widget _buildProfileMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final Color color = isDestructive ? Colors.red : AppColors.textDark;

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          color: color,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textLight),
      onTap: onTap,
    );
  }
}
