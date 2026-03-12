import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_item.dart';

class DismissibleTaskList extends StatefulWidget {
  const DismissibleTaskList({super.key});

  @override
  State<DismissibleTaskList> createState() => _DismissibleTaskListState();
}

class _DismissibleTaskListState extends State<DismissibleTaskList> {
  late List<Task> tasks;

  @override
  void initState() {
    super.initState();
    tasks = [
      Task(
        title: 'Swipe left to delete',
        subtitle: 'Try swiping this item',
        likes: 3,
        image: 'https://picsum.photos/100/100?random=1',
      ),
      Task(
        title: 'Another task',
        subtitle: 'You can also undo the deletion',
        likes: 5,
        image: 'https://picsum.photos/100/100?random=2',
      ),
    ];
  }

  void _removeTask(int index) {
    final removedTask = tasks[index];
    setState(() {
      tasks.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removedTask.title} removed'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              tasks.insert(index, removedTask);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dismissible Task List'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Dismissible(
            key: ValueKey(tasks[index].title),
            onDismissed: (_) => _removeTask(index),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: TaskItem(
              task: tasks[index],
              index: index,
              onDelete: () => _removeTask(index),
              onLikeChanged: (idx) {
                setState(() {
                  tasks[idx].likes++;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
