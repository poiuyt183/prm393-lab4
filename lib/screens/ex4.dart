import 'package:flutter/material.dart';

class Exercise4Screen extends StatefulWidget {
  const Exercise4Screen({super.key});

  @override
  State<Exercise4Screen> createState() => _Exercise4ScreenState();
}

class _Exercise4ScreenState extends State<Exercise4Screen> {
  // Local state to demonstrate theme toggling within this screen
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    // We wrap the content in a Theme widget to verify visual changes
    // In a real app, this state would likely live in MainApp or a Provider
    return Theme(
      data: _isDarkMode
          ? ThemeData.dark().copyWith(
              primaryColor: Colors.deepPurple,
              colorScheme: ColorScheme.dark(
                primary: Colors.deepPurple,
                secondary: Colors.deepPurpleAccent,
              ),
            )
          : ThemeData.light().copyWith(
              primaryColor: Colors.deepPurple,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
      child: Builder(
        builder: (context) {
          // Builder is needed to access the new 'Theme' context above
          return Scaffold(
            appBar: AppBar(
              title: const Text('Exercise 4 – App Structure & Theme'),
              actions: [
                Switch(
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                  },
                ),
                const SizedBox(width: 16),
              ],
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'This is a simple screen with theme toggle.',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Current Mode: ${_isDarkMode ? "Dark" : "Light"}',
                     style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('FAB Pressed!')),
                );
              },
              child: const Icon(Icons.add),
            ),
          );
        },
      ),
    );
  }
}
