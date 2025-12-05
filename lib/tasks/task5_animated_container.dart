import 'package:flutter/material.dart';

class Task5AnimatedContainer extends StatefulWidget {
  const Task5AnimatedContainer({super.key});

  @override
  State<Task5AnimatedContainer> createState() => _Task5AnimatedContainerState();
}

class _Task5AnimatedContainerState extends State<Task5AnimatedContainer> {
  bool _isExpanded = false;

  void _toggleContainer() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 5: AnimatedContainer'),
      ),
      body: Center(
        child: GestureDetector(
          onTap: _toggleContainer,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: _isExpanded ? 300 : 150,
            height: _isExpanded ? 300 : 150,
            decoration: BoxDecoration(
              color: _isExpanded ? Colors.purple : Colors.blue,
              borderRadius: BorderRadius.circular(_isExpanded ? 75 : 20),
            ),
            child: Center(
              child: Text(
                'Tap Me',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: _isExpanded ? 24 : 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
