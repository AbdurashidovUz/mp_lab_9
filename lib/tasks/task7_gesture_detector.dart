import 'package:flutter/material.dart';

class Task7GestureDetector extends StatefulWidget {
  const Task7GestureDetector({super.key});

  @override
  State<Task7GestureDetector> createState() => _Task7GestureDetectorState();
}

class _Task7GestureDetectorState extends State<Task7GestureDetector> {
  Color _backgroundColor = Colors.white;
  String _gestureType = 'Tap the box';

  void _handleTap() {
    setState(() {
      _backgroundColor = Colors.blue;
      _gestureType = 'Single Tap';
    });
  }

  void _handleDoubleTap() {
    setState(() {
      _backgroundColor = Colors.green;
      _gestureType = 'Double Tap';
    });
  }

  void _handleLongPress() {
    setState(() {
      _backgroundColor = Colors.red;
      _gestureType = 'Long Press';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 7: GestureDetector'),
      ),
      backgroundColor: _backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: _handleTap,
              onDoubleTap: _handleDoubleTap,
              onLongPress: _handleLongPress,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    _gestureType,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Try: Single Tap, Double Tap, Long Press',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
