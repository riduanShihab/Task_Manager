import 'package:flutter/material.dart';

// You'll need to create this file: lib/theme/app_colors.dart
// Or, for now, just copy the AppColors class into this file.

class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
  static const Color cardShadow = Color(0x1A000000); // Soft shadow
  static const Color selectedTab = Color(0xFF5B24E4);
  static const Color unselectedTab = Color(0xFF9E9E9E);
}

class TaskListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String date;

  const TaskListItem({
    super.key,
    required this.icon,
    required this.title,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 10.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: AppColors.primaryPurple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Icon(icon, color: AppColors.primaryPurple, size: 24),
        ),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(date, style: Theme.of(context).textTheme.bodyMedium),
        trailing: const Icon(Icons.more_vert, color: AppColors.textLight),
      ),
    );
  }
}
