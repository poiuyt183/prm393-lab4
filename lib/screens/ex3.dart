import 'package:flutter/material.dart';

class Exercise3Screen extends StatelessWidget {
  const Exercise3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3 – Layout Demo'),
        backgroundColor: Colors.deepPurple[50], // Consistent theme
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Now Playing',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Use Expanded to let ListView take remaining space
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  final items = [
                    {'title': 'Avatar', 'initial': 'A', 'color': Colors.purple[100]},
                    {'title': 'Inception', 'initial': 'I', 'color': Colors.blue[100]},
                    {'title': 'Interstellar', 'initial': 'I', 'color': Colors.indigo[100]},
                    {'title': 'Joker', 'initial': 'J', 'color': Colors.grey[200]},
                  ];
                  final item = items[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: item['color'] as Color,
                        child: Text(item['initial'] as String),
                      ),
                      title: Text(item['title'] as String),
                      subtitle: const Text('Sample description'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
