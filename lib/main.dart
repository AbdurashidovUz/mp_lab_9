import 'package:flutter/material.dart';
import 'tasks/task1_widgets.dart';
import 'tasks/task4_combining.dart';
import 'tasks/task5_animated_container.dart';
import 'tasks/task6_explicit_animation.dart';
import 'tasks/task7_gesture_detector.dart';
import 'tasks/task8_themed_app.dart';
import 'tasks/task9_animated_list.dart';
import 'tasks/task10_mini_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab 9',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Lab 9 - All Tasks'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildTaskCard(
            context,
            'Task 1: Understanding Widgets',
            'Container, Row, Column, Wrap',
            Icons.widgets,
            Colors.blue,
            const Task1Widgets(),
          ),
          _buildTaskCard(
            context,
            'Task 2 & 3: Custom Widgets',
            'CustomTitle & CustomCounter',
            Icons.construction,
            Colors.green,
            null,
          ),
          _buildTaskCard(
            context,
            'Task 4: Combining Widgets',
            'Using custom widgets together',
            Icons.merge_type,
            Colors.orange,
            const Task4Combining(),
          ),
          _buildTaskCard(
            context,
            'Task 5: AnimatedContainer',
            'Implicit animation demo',
            Icons.animation,
            Colors.purple,
            const Task5AnimatedContainer(),
          ),
          _buildTaskCard(
            context,
            'Task 6: Explicit Animation',
            'AnimationController & Tween',
            Icons.play_circle,
            Colors.red,
            const Task6ExplicitAnimation(),
          ),
          _buildTaskCard(
            context,
            'Task 7: GestureDetector',
            'Tap, Double Tap, Long Press',
            Icons.touch_app,
            Colors.teal,
            const Task7GestureDetector(),
          ),
          _buildTaskCard(
            context,
            'Task 8: Themed App',
            'Light & Dark mode toggle',
            Icons.brightness_6,
            Colors.indigo,
            const Task8ThemedApp(),
          ),
          _buildTaskCard(
            context,
            'Task 9: AnimatedList',
            'List with animated insertions',
            Icons.list,
            Colors.pink,
            const Task9AnimatedList(),
          ),
          _buildTaskCard(
            context,
            'Task 10: Mini Project',
            'Complete interactive UI',
            Icons.star,
            Colors.amber,
            const Task10MiniProject(),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget? destination,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white, size: 30),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: destination != null
            ? const Icon(Icons.arrow_forward_ios)
            : const Icon(Icons.check_circle, color: Colors.green),
        onTap: destination != null
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => destination),
                );
              }
            : null,
      ),
    );
  }
}
