import 'package:flutter/material.dart';

class ReorderableDismissibleExample extends StatefulWidget {
  const ReorderableDismissibleExample({super.key});

  @override
  State<ReorderableDismissibleExample> createState() =>
      _ReorderableDismissibleExampleState();
}

class _ReorderableDismissibleExampleState
    extends State<ReorderableDismissibleExample> {
  final List<String> items = [
    'Swipe to delete',
    'Drag to reorder',
    'Combine both features',
    'Flutter is awesome',
    'Keep learning',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reorderable + Dismissible'),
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
            Dismissible(
              key: ValueKey(items[index]),
              onDismissed: (direction) {
                final removed = items[index];
                setState(() {
                  items.removeAt(index);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$removed dismissed'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 16),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: ListTile(
                key: ValueKey('tile_${items[index]}'),
                leading: const Icon(Icons.drag_handle),
                title: Text(items[index]),
                tileColor: Colors.blue[50],
                contentPadding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                trailing: const Icon(Icons.clear),
              ),
            ),
        ],
      ),
    );
  }
}
