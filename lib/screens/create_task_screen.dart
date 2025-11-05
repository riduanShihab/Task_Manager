import 'package:flutter/material.dart';
import '../widgets/gradient_button.dart'; // Our new button
import 'package:intl/intl.dart'; // We need this for formatting dates/times
import '../models/task.dart'; // <-- 1. IMPORT THE TASK MODEL

// Copy the AppColors class here, or import it from your theme file
class AppColors {
  static const Color primaryPurple = Color(0xFF5B24E4);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF333333);
  static const Color textLight = Color(0xFF888888);
}

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();
  final _startTimeController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _selectedCategory = 'Design';
  final List<String> _categories = [
    'Design',
    'Meeting',
    'Coding',
    'BDE',
    'Testing',
    'Quick call',
  ];

  @override
  void dispose() {
    // Clean up controllers
    _nameController.dispose();
    _dateController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // --- Date Picker ---
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat.yMMMMd().format(
          picked,
        ); // e.g., "October 24, 2020"
      });
    }
  }

  // --- Time Picker ---
  Future<void> _selectTime(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        controller.text = picked.format(context); // Formats as '1:22 PM'
      });
    }
  }

  // --- 2. THIS IS THE UPDATED SAVE FUNCTION ---
  void _createTask() {
    // Create the new task object
    final newTask = Task(
      name: _nameController.text.isNotEmpty ? _nameController.text : "Untitled Task",
      date: _dateController.text.isNotEmpty ? _dateController.text : DateFormat.yMMMMd().format(DateTime.now()),
      startTime: _startTimeController.text.isNotEmpty ? _startTimeController.text : "N/A",
      endTime: _endTimeController.text.isNotEmpty ? _endTimeController.text : "N/A",
      description: _descriptionController.text,
      category: _selectedCategory,
      // We pass the integer codePoint, not the IconData object
      iconCodePoint: Icons.list_alt.codePoint, // <-- THE FIX
    );

    // Return the new task to the previous screen (CalendarScreen)
    Navigator.of(context).pop(newTask);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // We use a purple background for the AppBar and header
      backgroundColor: AppColors.primaryPurple,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // --- 1. The Non-Scrolling Purple Header ---
          _buildHeader(),

          // --- 2. The Scrolling White Body ---
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: AppColors.backgroundWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTimeFields(),
                    const SizedBox(height: 24),
                    _buildDescriptionField(),
                    const SizedBox(height: 24),
                    _buildCategoryChips(),
                    const SizedBox(height: 40),
                    GradientButton(
                      text: 'Create Task',
                      // --- 3. CALL THE NEW FUNCTION ---
                      onPressed: _createTask, 
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Create a Task',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildHeaderTextField(label: 'Name', controller: _nameController),
          const SizedBox(height: 16),
          _buildHeaderTextField(
            label: 'Date',
            controller: _dateController,
            isReadOnly: true,
            onTap: () => _selectDate(context),
            icon: Icons.calendar_today_outlined,
          ),
        ],
      ),
    );
  }

  Widget _buildTimeFields() {
    return Row(
      children: [
        Expanded(
          child: _buildBodyTextField(
            label: 'Start Time',
            controller: _startTimeController,
            isReadOnly: true,
            onTap: () => _selectTime(context, _startTimeController),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildBodyTextField(
            label: 'End Time',
            controller: _endTimeController,
            isReadOnly: true,
            onTap: () => _selectTime(context, _endTimeController),
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return _buildBodyTextField(
      label: 'Description',
      controller: _descriptionController,
      maxLines: 4,
    );
  }

  Widget _buildCategoryChips() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: _categories.map((category) {
            bool isSelected = _selectedCategory == category;
            return ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              // --- 4. FIX FOR DEPRECATION WARNING ---
              selectedColor: AppColors.primaryPurple.withAlpha(26),
              labelStyle: TextStyle(
                color: isSelected
                    ? AppColors.primaryPurple
                    : AppColors.textLight,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              backgroundColor: Colors.grey.shade100,
              shape: StadiumBorder(
                side: BorderSide(
                  color: isSelected
                      // --- 5. FIX FOR DEPRECATION WARNING ---
                      ? AppColors.primaryPurple.withAlpha(26)
                      : Colors.grey.shade200,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Custom text field for the purple header
  Widget _buildHeaderTextField({
    required String label,
    required TextEditingController controller,
    bool isReadOnly = false,
    VoidCallback? onTap,
    IconData? icon,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: isReadOnly,
      onTap: onTap,
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        suffixIcon: icon != null
            ? Icon(icon, color: Colors.white70, size: 20)
            : null,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white54),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }

  // Custom text field for the white body
  Widget _buildBodyTextField({
    required String label,
    required TextEditingController controller,
    bool isReadOnly = false,
    VoidCallback? onTap,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: isReadOnly,
      onTap: onTap,
      maxLines: maxLines,
      style: const TextStyle(color: AppColors.textDark, fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textLight),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black12),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryPurple),
        ),
      ),
    );
  }
}