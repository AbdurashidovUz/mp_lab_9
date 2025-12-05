import 'package:flutter/material.dart';

class Task6ExplicitAnimation extends StatefulWidget {
  const Task6ExplicitAnimation({super.key});

  @override
  State<Task6ExplicitAnimation> createState() => _Task6ExplicitAnimationState();
}

class _Task6ExplicitAnimationState extends State<Task6ExplicitAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: const Offset(1, 0),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 6: Explicit Animation'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 200,
            child: SlideTransition(
              position: _animation,
              child: const FlutterLogo(size: 100),
            ),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: _startAnimation,
            child: const Text('Start Animation'),
          ),
        ],
      ),
    );
  }
}
