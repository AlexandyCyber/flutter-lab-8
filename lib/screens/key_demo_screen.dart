import 'package:flutter/material.dart';

class KeyDemoScreen extends StatefulWidget {
  const KeyDemoScreen({super.key});

  @override
  State<KeyDemoScreen> createState() => _KeyDemoScreenState();
}

class _KeyDemoScreenState extends State<KeyDemoScreen> {
  final List<Map<String, String>> items = [
    {'id': '1', 'color': 'Red', 'hex': '#FF0000'},
    {'id': '2', 'color': 'Green', 'hex': '#00FF00'},
    {'id': '3', 'color': 'Blue', 'hex': '#0000FF'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Key Demo - ValueKey vs ObjectKey'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Why Keys Matter in Flutter:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ValueKey vs ObjectKey:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            'ValueKey: Uses simple values (string, int, etc.)',
                            'Good for identifying items by unique values',
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            'ObjectKey: Uses object identity',
                            'Good for identifying items by object reference',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ReorderableListView Keys:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            '❌ DON\'T use index as key',
                            'Indices change when items are reordered',
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            '✅ DO use ValueKey with stable values',
                            'Use unique identifiers like task.title or task.id',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Dismissible Keys:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            'Must be unique across siblings',
                            'Identifies which item is being dismissed',
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint(
                            'Works best with ValueKey',
                            'Pair with ReorderableListView ValueKey',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
      ],
    );
  }
}
