import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_list_item.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class ProjectDetailsScreen extends StatelessWidget {
  final String projectTitle;
  final List<Task> allTasks;

  const ProjectDetailsScreen({
    super.key,
    required this.projectTitle,
    required this.allTasks,
  });

  @override
  Widget build(BuildContext context) {
    // Filter the tasks to find ones that match this project's category
    // Note: This assumes projectTitle matches a task.category (e.g., "Design", "Coding")
    final List<Task> projectTasks = allTasks
        .where((task) => task.category == projectTitle)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.primaryPurple,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        elevation: 0,
        title: Text(projectTitle, style: const TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // A simple header
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Tasks for $projectTitle',
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),
          ),

          // The list of tasks
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.backgroundWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.all(20.0),
                itemCount: projectTasks.length,
                itemBuilder: (context, index) {
                  final task = projectTasks[index];
                  return TaskListItem(
                    icon: task.icon,
                    title: task.name,
                    date: '${task.startTime} - ${task.endTime}',
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}