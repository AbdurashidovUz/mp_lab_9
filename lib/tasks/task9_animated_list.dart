import 'package:flutter/material.dart';

class Task9AnimatedList extends StatefulWidget {
  const Task9AnimatedList({super.key});

  @override
  State<Task9AnimatedList> createState() => _Task9AnimatedListState();
}

class _Task9AnimatedListState extends State<Task9AnimatedList> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];
  int _counter = 4;

  void _addItem() {
    final newItem = 'Item $_counter';
    _items.add(newItem);
    _listKey.currentState?.insertItem(_items.length - 1);
    _counter++;
  }

  Widget _buildItem(String item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 4,
        child: ListTile(
          leading: const Icon(Icons.star, color: Colors.amber),
          title: Text(item, style: const TextStyle(fontSize: 18)),
          trailing: const Icon(Icons.arrow_forward_ios),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task 9: AnimatedList'),
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          return _buildItem(_items[index], animation);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}
