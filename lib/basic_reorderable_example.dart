import 'package:flutter/material.dart';

class BasicReorderableExample extends StatefulWidget {
  const BasicReorderableExample({super.key});

  @override
  State<BasicReorderableExample> createState() =>
      _BasicReorderableExampleState();
}

class _BasicReorderableExampleState extends State<BasicReorderableExample> {
  final List<String> items = ['Item 1', 'Item 2', 'Item 3', 'Item 4', 'Item 5'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basic Reorderable Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ReorderableListView(
        onReorder: (int oldIndex, int newIndex) {
          setState(() {
            if (newIndex > oldIndex) {
              newIndex -= 1;
            }
            final item = items.removeAt(oldIndex);
            items.insert(newIndex, item);
          });
        },
        children: [
          for (int index = 0; index < items.length; index++)
            ListTile(
              key: ValueKey(items[index]),
              leading: const Icon(Icons.drag_handle),
              title: Text(items[index]),
              tileColor: Colors.grey[100],
              contentPadding: const EdgeInsets.all(16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              trailing: const Icon(Icons.arrow_upward),
            ),
        ],
      ),
    );
  }
}
