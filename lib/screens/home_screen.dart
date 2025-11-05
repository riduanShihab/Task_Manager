import 'package:flutter/material.dart';
import '../widgets/task_list_item.dart';
import '../models/task.dart';
import '../widgets/project_card.dart'; // <-- IMPORT THE REUSABLE CARD
import 'project_details_screen.dart'; // <-- IMPORT THE NEW SCREEN
import 'profile_screen.dart';

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
  static const Color cardShadow = Color(0x1A000000); // Soft shadow
}

// A simple class to hold our project data
// (In a bigger app, this would be in its own model file)
class Project {
  final String title;
  final String category; // This MUST match a task category
  final String date;
  final IconData icon;

  Project({
    required this.title,
    required this.category,
    required this.date,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  final List<Task> tasks;

  const HomeScreen({super.key, required this.tasks});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedFilterIndex = 0;

  // --- DEFINE OUR PROJECTS ---
  // We use the task categories ("Design", "Coding", "Meeting")
  // as the link between a Project and its Tasks.
  final List<Project> _projects = [
    Project(
      title: 'UI/UX Design',
      category: 'Design', // This links to tasks with category "Design"
      date: 'October 20, 2026',
      icon: Icons.design_services,
    ),
    Project(
      title: 'Development',
      category: 'Coding', // This links to "Coding" tasks
      date: 'October 24, 2026',
      icon: Icons.code,
    ),
    Project(
      title: 'Client Meetings',
      category: 'Meeting', // This links to "Meeting" tasks
      date: 'October 28, 2026',
      icon: Icons.people,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.backgroundWhite,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: AppColors.textDark),
          onPressed: () {
            /* TODO: Handle menu */
          },
        ),
       actions: [
      IconButton(
        icon: const Icon(Icons.person_outline, color: AppColors.textDark),
        onPressed: () {
          // --- NAVIGATION HAPPENS HERE ---
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ProfileScreen(),
            ),
          );
        },
      ),
    ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGreeting(),
              const SizedBox(height: 24),
              _buildTaskFilter(),
              const SizedBox(height: 24),
              // --- UPDATED CAROUSEL ---
              _buildProjectCarousel(),
              const SizedBox(height: 30),
              _buildProgressList(widget.tasks),
            ],
          ),
        ),
      ),
    );
  }

  // --- THIS WIDGET IS NOW UPDATED ---
  Widget _buildProjectCarousel() {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _projects.length, // Build from our list
        itemBuilder: (context, index) {
          final project = _projects[index];

          // Wrap the card in a GestureDetector to make it tappable
          return GestureDetector(
            onTap: () {
              // --- NAVIGATION HAPPENS HERE ---
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProjectDetailsScreen(
                    // Pass the project's category as the title
                    projectTitle: project.category,
                    // Pass the complete task list for filtering
                    allTasks: widget.tasks,
                  ),
                ),
              );
            },
            child: ProjectCard(
              title: project.title,
              subtitle: project.category,
              date: project.date,
              icon: project.icon,
            ),
          );
        },
      ),
    );
  }

  // ... (All other helper widgets _buildGreeting, _buildTaskFilter, etc. are the same) ...

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello Prashanta!',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text('Have a nice day.', style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildTaskFilter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFilterChip(text: 'My Tasks', index: 0),
        _buildFilterChip(text: 'In-progress', index: 1),
        _buildFilterChip(text: 'Completed', index: 2),
      ],
    );
  }

  Widget _buildFilterChip({required String text, required int index}) {
    bool isSelected = _selectedFilterIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryPurple.withAlpha(26) // DEPRECATION FIX
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? AppColors.primaryPurple : AppColors.textLight,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildProgressList(List<Task> tasks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Progress',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          itemCount: tasks.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final task = tasks[index];
            return TaskListItem(
              icon: task.icon,
              title: task.name,
              date: task.date,
            );
          },
        ),
      ],
    );
  }
}
