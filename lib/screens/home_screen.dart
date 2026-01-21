import 'package:flutter/material.dart';
import 'ex1.dart';
import 'ex2.dart';
import 'ex3.dart';
import 'ex4.dart';
import 'ex5.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 – Flutter UI Fundamentals'),
        backgroundColor: Colors.deepPurple[50],
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      backgroundColor: Colors.deepPurple[30],
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
        children: [
          _buildExerciseButton(
            context,
            'Exercise 1 – Core Widgets Demo',
            const Exercise1Screen(),
          ),
          _buildExerciseButton(
            context,
            'Exercise 2 – Input Controls Demo',
            const Exercise2Screen(),
          ),
          _buildExerciseButton(
            context,
            'Exercise 3 – Layout Demo',
            const Exercise3Screen(),
          ),
          _buildExerciseButton(
            context,
            'Exercise 4 – App Structure & Theme',
            const Exercise4Screen(),
          ),
          _buildExerciseButton(
            context,
            'Exercise 5 – Common UI Fixes',
            const Exercise5Screen(),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseButton(
    BuildContext context,
    String title,
    Widget destination,
  ) {
    return Card(
      elevation: 0,
      color: Colors.deepPurple[50], // Light purple background as in screenshot
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.black54,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
