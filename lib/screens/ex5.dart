import 'package:flutter/material.dart';

class Exercise5Screen extends StatefulWidget {
  const Exercise5Screen({super.key});

  @override
  State<Exercise5Screen> createState() => _Exercise5ScreenState();
}

class _Exercise5ScreenState extends State<Exercise5Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 – Common UI Fixes'),
        backgroundColor: Colors.deepPurple[50],
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 16,
          bottom: 100,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Correct ListView inside Column using Expanded',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),

            // Fix 1: ListView inside Column using Expanded
            Expanded(
              child: ListView(
                children: [
                  _buildListItem('Movie A'),
                  _buildListItem('Movie B'),
                  _buildListItem('Movie C'),
                  _buildListItem('Movie D'),
                ],
              ),
            ),

            const Divider(height: 32),

            // Fix 2: Demonstration of handling overflow (conceptually separate here)
            // In a real scenario, the whole screen might be scrollable if content > screen height
            // Here we just emulate a "small screen" section or complex content
            const Text(
              'Other Fixes Demo:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Fix 3: State update is handled by StatefulWidget (implicit)
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('State Updated!')),
                      );
                    },
                    child: const Text('Test State Update'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      // Fix 4: Context is valid here for DatePicker
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: ThemeData.light(),
                            child: child!,
                          );
                        },
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      
                      if (context.mounted && pickedDate != null) {
                         ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Selected: \${pickedDate.toString().split(" ")[0]}')),
                        );
                      }
                    },
                    child: const Text('Test Context (DatePicker)'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem(String title) {
    return ListTile(
      leading: const Icon(Icons.movie, color: Colors.black54),
      title: Text(title),
      contentPadding: EdgeInsets.zero,
    );
  }
}
