import 'package:flutter/material.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final IconData icon; // Let's make the icon customizable

  const ProjectCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    this.icon = Icons.desktop_windows, // Default icon
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 16.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF8E44FD), AppColors.primaryPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(51), // DEPRECATION FIX
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white), // Use the parameter
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
