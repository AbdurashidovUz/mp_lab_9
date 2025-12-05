import 'package:flutter/material.dart';
import '../widgets/custom_title.dart';
import '../widgets/custom_counter.dart';

class Task4Combining extends StatelessWidget {
  const Task4Combining({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 4: Combining Custom Widgets'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTitle(text: 'Welcome', color: Colors.blue),
            const SizedBox(height: 20),
            CustomTitle(text: 'Counter Demo', color: Colors.purple),
            const SizedBox(height: 30),
            const CustomCounter(),
            const SizedBox(height: 30),
            CustomTitle(text: 'Thank You', color: Colors.green),
          ],
        ),
      ),
    );
  }
}
