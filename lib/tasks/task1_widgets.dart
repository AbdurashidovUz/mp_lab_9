import 'package:flutter/material.dart';

class Task1Widgets extends StatelessWidget {
  const Task1Widgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 1: Understanding Widgets'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Container:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              width: 200,
              height: 100,
              color: Colors.blue,
              child: const Center(child: Text('Container', style: TextStyle(color: Colors.white))),
            ),
            const SizedBox(height: 20),
            const Text('Row:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(width: 80, height: 80, color: Colors.red),
                Container(width: 80, height: 80, color: Colors.green),
                Container(width: 80, height: 80, color: Colors.yellow),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Column:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Column(
              children: [
                Container(width: 150, height: 50, color: Colors.purple),
                const SizedBox(height: 10),
                Container(width: 150, height: 50, color: Colors.orange),
                const SizedBox(height: 10),
                Container(width: 150, height: 50, color: Colors.pink),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Wrap:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                Container(width: 100, height: 100, color: Colors.cyan),
                Container(width: 100, height: 100, color: Colors.teal),
                Container(width: 100, height: 100, color: Colors.indigo),
                Container(width: 100, height: 100, color: Colors.amber),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
