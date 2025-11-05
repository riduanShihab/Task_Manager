import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart'; // Import Hive
import 'package:intl/intl.dart'; // Import intl for dates
import 'screens/home_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/search_screen.dart';
import 'models/task.dart'; // Import your Task model

// --- App Colors (from your design) ---
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
  static const Color cardShadow = Color(0x1A000000); // Soft shadow
  static const Color selectedTab = Color(0xFF5B24E4); // Purple for active tab
  static const Color unselectedTab = Color(0xFF9E9E9E); // Grey for inactive tab
}

// --- THIS IS THE UPDATED main() FUNCTION ---
Future<void> main() async {
  // 1. Ensure Flutter is ready
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Hive and tell it where to store data
  await Hive.initFlutter();

  // 3. Register our TaskAdapter (from the generated file)
  if (!Hive.isAdapterRegistered(TaskAdapter().typeId)) {
    Hive.registerAdapter(TaskAdapter());
  }

  // 4. Open our "tasks" box. This is where the data will live.
  await Hive.openBox<Task>('tasks');

  // 5. Run the app
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primaryPurple,
        scaffoldBackgroundColor: AppColors.backgroundWhite,
        fontFamily:
            'Sans-serif', // Use a font like Poppins or Montserrat (add to pubspec.yaml)
        // Text Theme
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 28.0,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
          headlineMedium: TextStyle(
            fontSize: 24.0,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
          bodyLarge: TextStyle(fontSize: 16.0, color: AppColors.textDark),
          bodyMedium: TextStyle(fontSize: 14.0, color: AppColors.textLight),
        ),

        // Bottom Nav Bar Theme
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.backgroundWhite,
          selectedItemColor: AppColors.selectedTab,
          unselectedItemColor: AppColors.unselectedTab,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          elevation: 5.0,
        ),
      ),
      home: const AppShell(), // This is our main app structure
    );
  }
}

// --- Main App Shell (Manages Bottom Nav Bar) ---

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0; // Tracks the currently active tab

  // --- State Management ---
  late final Box<Task> _taskBox;
  List<Task> _allTasks = []; // Start with an empty list

  @override
  void initState() {
    super.initState();
    _taskBox = Hive.box<Task>('tasks'); // Get the opened box
    _loadTasks(); // Load tasks from database
  }

  // --- 1. LOAD TASKS FROM DATABASE ---
  void _loadTasks() {
    // If the box is empty, add our dummy tasks
    if (_taskBox.isEmpty) {
      _addDummyTasks();
    }
    // Load all tasks from the box into our list
    setState(() {
      _allTasks = _taskBox.values.toList();
    });
  }

  // --- 2. SAVE NEW TASKS TO DATABASE ---
  void _addTask(Task task) {
    _taskBox.add(task); // Save to the Hive database
    _loadTasks(); // Reload the list from the DB (this calls setState)
  }

  // --- 3. DUMMY TASKS (with iconCodePoint) ---
  void _addDummyTasks() {
    final String today = DateFormat.yMMMMd().format(DateTime.now());

    final dummyTask1 = Task(
      name: "Initial Design Changes",
      date: today, // Use today's date
      startTime: "10:00 AM",
      endTime: "11:00 AM",
      description: "Update the main logo and color palette.",
      category: "Design",
      iconCodePoint: Icons.design_services.codePoint,
    );

    final dummyTask2 = Task(
      name: "Client Meeting",
      date: today, // Use today's date
      startTime: "02:00 PM",
      endTime: "03:00 PM",
      description: "Discuss milestone 2.",
      category: "Meeting",
      iconCodePoint: Icons.people.codePoint,
    );

    _taskBox.put('dummy1', dummyTask1);
    _taskBox.put('dummy2', dummyTask2);
  }
  // --- End of State Management ---

  // This function just updates the index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // --- THIS IS THE FIX ---
    // The list of screens is now built fresh every time build() runs.
    // This means they always get the *newest* version of _allTasks.
    final List<Widget> widgetOptions = <Widget>[
      HomeScreen(tasks: _allTasks), // Pass the CURRENT task list
      CalendarScreen(
        tasks: _allTasks, // Pass the CURRENT task list
        onAddTask: _addTask, // Pass the function to add new tasks
      ),
      const NotificationsScreen(), // Real screen
      const SearchScreen(), // Real screen
    ];

    return Scaffold(
      body: Center(child: widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

// --- NO PLACEHOLDERS NEEDED - ALL SCREENS ARE IMPORTED ---
