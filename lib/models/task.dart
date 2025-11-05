import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'task.g.dart'; // This line is correct

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String date;

  @HiveField(2)
  final String startTime;

  @HiveField(3)
  final String endTime;

  @HiveField(4)
  final String description;

  @HiveField(5)
  final String category;

  @HiveField(6)
  final int iconCodePoint; // We store the code point (an int)

  // --- THIS IS THE CORRECT CONSTRUCTOR ---
  // It must accept the integer 'iconCodePoint'
  Task({
    required this.name,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.description,
    required this.category,
    required this.iconCodePoint, // <-- It requires the 'int'
  });

  // This "getter" converts the int back to an IconData
  // so the rest of your app doesn't break
  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');
}
