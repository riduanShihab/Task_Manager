import 'package:flutter/material.dart';
import 'create_task_screen.dart';
import '../widgets/task_list_item.dart';
import 'package:intl/intl.dart';
import '../models/task.dart'; // <-- Import the Task model

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class CalendarScreen extends StatefulWidget {
  // --- Parameters to RECEIVE the task list ---
  final List<Task> tasks;
  final Function(Task) onAddTask;
  // --- End of Parameters ---

  const CalendarScreen({
    super.key,
    required this.tasks, // <-- THIS LINE FIXES THE ERROR
    required this.onAddTask, // <-- THIS LINE FIXES THE ERROR
  });

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selectedDate = DateTime.now();

  // This function handles opening the "Create Task" page
  // and getting the new task back
  void _navigateToCreateTask() async {
    // Wait for the CreateTaskScreen to pop and return a value
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CreateTaskScreen()),
    );

    // If the result is a Task, call the function from main.dart
    // to add it to the master list
    if (result != null && result is Task) {
      widget.onAddTask(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    String formattedMonth = DateFormat('MMM, yyyy').format(_selectedDate);

    // Filter the master list to get tasks for the selected date
    final tasksForSelectedDay = widget.tasks.where((task) {
      try {
        // Try parsing the date
        final taskDate = DateFormat.yMMMMd().parse(task.date);
        return taskDate.day == _selectedDate.day &&
            taskDate.month == _selectedDate.month &&
            taskDate.year == _selectedDate.year;
      } catch (e) {
        // If parsing fails, just ignore this task
        return false;
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.textDark),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  formattedMonth,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add Task'),
                  onPressed: _navigateToCreateTask, // <-- Use the new function
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildDateSelector(),
            const SizedBox(height: 30),
            Text(
              'Tasks',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // --- This list is now dynamic ---
            Expanded(
              child: ListView.builder(
                itemCount: tasksForSelectedDay.length,
                itemBuilder: (context, index) {
                  final task = tasksForSelectedDay[index];
                  return TaskListItem(
                    icon: task.icon,
                    title: task.name,
                    date: '${task.startTime} - ${task.endTime}',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    final int daysToBuild = 30;
    // Let's start the calendar from the beginning of the current week
    final DateTime now = DateTime.now();
    // Handle weekday starting on Sunday (7) or Monday (1)
    final int daysToSubtract = now.weekday == 7 ? 0 : now.weekday;
    final DateTime weekStart = now.subtract(Duration(days: daysToSubtract));

    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: daysToBuild,
        itemBuilder: (context, index) {
          final DateTime date = weekStart.add(Duration(days: index));
          final String dayOfWeek = DateFormat('E').format(date).substring(0, 2);
          final String dayOfMonth = DateFormat('d').format(date);

          final bool isSelected =
              date.day == _selectedDate.day &&
              date.month == _selectedDate.month &&
              date.year == _selectedDate.year;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = date;
              });
            },
            child: _buildDateChip(dayOfWeek, dayOfMonth, isSelected),
          );
        },
      ),
    );
  }

  Widget _buildDateChip(String day, String date, bool isSelected) {
    return Container(
      width: 50,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primaryPurple.withAlpha(26) // <-- FIX for withOpacity
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              color: isSelected ? AppColors.primaryPurple : AppColors.textLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            date,
            style: TextStyle(
              color: isSelected ? AppColors.primaryPurple : AppColors.textDark,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
