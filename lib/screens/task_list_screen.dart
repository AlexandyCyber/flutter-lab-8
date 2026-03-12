import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/task_item.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  late List<Task> tasks;
  String sortBy = 'default';
  bool showFavorites = false;

  @override
  void initState() {
    super.initState();
    tasks = [
      Task(
        title: 'Learn Flutter',
        subtitle: 'Mobile Development',
        likes: 5,
        image: 'https://picsum.photos/100/100?random=1',
      ),
      Task(
        title: 'Build UI Components',
        subtitle: 'Flutter Widgets',
        likes: 8,
        image: 'https://picsum.photos/100/100?random=2',
      ),
      Task(
        title: 'Implement State Management',
        subtitle: 'Provider & BLoC',
        likes: 12,
        image: 'https://picsum.photos/100/100?random=3',
      ),
      Task(
        title: 'Add Animations',
        subtitle: 'Animation Framework',
        likes: 7,
        image: 'https://picsum.photos/100/100?random=4',
      ),
      Task(
        title: 'Deploy to App Store',
        subtitle: 'iOS & Android',
        likes: 10,
        image: 'https://picsum.photos/100/100?random=5',
      ),
      Task(
        title: 'Write Unit Tests',
        subtitle: 'Testing Best Practices',
        likes: 6,
        image: 'https://picsum.photos/100/100?random=6',
      ),
      Task(
        title: 'Optimize Performance',
        subtitle: 'Performance Tuning',
        likes: 9,
        image: 'https://picsum.photos/100/100?random=7',
      ),
    ];
  }

  List<Task> get displayedTasks {
    List<Task> filtered = List.from(tasks);

    if (showFavorites) {
      filtered = filtered.where((task) => task.likes > 0).toList();
    }

    switch (sortBy) {
      case 'likes':
        filtered.sort((a, b) => b.likes.compareTo(a.likes));
        break;
      case 'title':
        filtered.sort((a, b) => a.title.compareTo(b.title));
        break;
      default:
        break;
    }

    return filtered;
  }

  void _addTask(String title, String subtitle) {
    setState(() {
      tasks.add(
        Task(
          title: title,
          subtitle: subtitle,
          likes: 0,
          image: 'https://picsum.photos/100/100?random=${tasks.length}',
        ),
      );
    });
  }

  void _removeTask(int index) {
    final removedTask = displayedTasks[index];
    final originalIndex = tasks.indexOf(removedTask);

    setState(() {
      tasks.removeAt(originalIndex);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removedTask.title} removed'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              tasks.insert(originalIndex, removedTask);
            });
          },
        ),
      ),
    );
  }

  void _reorderTasks(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final task = tasks.removeAt(oldIndex);
      tasks.insert(newIndex, task);
    });
  }

  void _incrementLikes(int index) {
    setState(() {
      displayedTasks[index].likes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Chip(
                label: Text('${displayedTasks.length} Tasks'),
                backgroundColor: Theme.of(context).colorScheme.primary,
                labelStyle: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AddTaskDialog(onAdd: _addTask),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Task'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: displayedTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.task_alt, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          showFavorites && tasks.isNotEmpty
                              ? 'No favorites yet'
                              : 'No tasks yet',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  )
                : ReorderableListView(
                    onReorder: _reorderTasks,
                    children: [
                      for (int i = 0; i < displayedTasks.length; i++)
                        Dismissible(
                          key: ValueKey(displayedTasks[i].title),
                          onDismissed: (_) => _removeTask(i),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 16),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          child: TaskItem(
                            key: ValueKey('task_${displayedTasks[i].title}'),
                            task: displayedTasks[i],
                            index: i,
                            onDelete: () => _removeTask(i),
                            onLikeChanged: (_) => _incrementLikes(i),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
      floatingActionButton: buildFloatingActionButton(context),
    );
  }

  Widget buildFloatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AddTaskDialog(onAdd: _addTask),
        );
      },
      child: const Icon(Icons.add),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Text(
              'Task Manager Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.sort),
            title: const Text('Sort by Default'),
            selected: sortBy == 'default',
            onTap: () {
              setState(() => sortBy = 'default');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Sort by Likes'),
            selected: sortBy == 'likes',
            onTap: () {
              setState(() => sortBy = 'likes');
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.sort_by_alpha),
            title: const Text('Sort by Title'),
            selected: sortBy == 'title',
            onTap: () {
              setState(() => sortBy = 'title');
              Navigator.pop(context);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Show Only Favorites'),
            trailing: Switch(
              value: showFavorites,
              onChanged: (value) {
                setState(() => showFavorites = value);
                Navigator.pop(context);
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_sweep),
            title: const Text('Clear All Tasks'),
            textColor: Colors.red,
            iconColor: Colors.red,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear All Tasks?'),
                  content: const Text('This action cannot be undone.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() => tasks.clear());
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Delete',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total Tasks: ${tasks.length}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
