import 'package:flutter/material.dart';
import '../widgets/custom_title.dart';
import '../widgets/custom_counter.dart';

class Task10MiniProject extends StatefulWidget {
  const Task10MiniProject({super.key});

  @override
  State<Task10MiniProject> createState() => _Task10MiniProjectState();
}

class _Task10MiniProjectState extends State<Task10MiniProject> {
  bool _isDarkMode = false;
  bool _isExpanded = false;

  ThemeData get _lightTheme => ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[100],
      );

  ThemeData get _darkTheme => ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[900],
      );

  void _toggleContainer() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDarkMode ? _darkTheme : _lightTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Task 10: Mini Project'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            Switch(
              value: _isDarkMode,
              onChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              CustomTitle(
                text: 'Interactive Dashboard',
                color: _isDarkMode ? Colors.purpleAccent : Colors.deepPurple,
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CustomTitle(
                        text: 'Counter Widget',
                        color: _isDarkMode ? Colors.blueAccent : Colors.blue,
                      ),
                      const SizedBox(height: 20),
                      const CustomCounter(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: _toggleContainer,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  width: _isExpanded ? 320 : 200,
                  height: _isExpanded ? 200 : 120,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _isExpanded
                          ? [Colors.purple, Colors.deepPurple]
                          : [Colors.blue, Colors.cyan],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(_isExpanded ? 40 : 20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 15,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isExpanded ? Icons.touch_app : Icons.pan_tool,
                          color: Colors.white,
                          size: _isExpanded ? 60 : 40,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _isExpanded ? 'Expanded!' : 'Tap to Expand',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: _isExpanded ? 20 : 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              CustomTitle(
                text: 'Theme: ${_isDarkMode ? "Dark" : "Light"}',
                color: _isDarkMode ? Colors.amber : Colors.orange,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
