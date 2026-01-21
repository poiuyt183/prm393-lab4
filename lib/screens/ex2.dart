import 'package:flutter/material.dart';

class Exercise2Screen extends StatefulWidget {
  const Exercise2Screen({super.key});

  @override
  State<Exercise2Screen> createState() => _Exercise2ScreenState();
}

enum Genre { action, comedy, none }

class _Exercise2ScreenState extends State<Exercise2Screen> {
  double _rating = 50;
  bool _isMovieActive = false;
  Genre _selectedGenre = Genre.none;
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 2 – Input Controls Demo'),
        backgroundColor: Colors.deepPurple[50], // Consistent theme
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          // Rating Slider
          const Text(
            'Rating (Slider)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Slider(
            value: _rating,
            min: 0,
            max: 100,
            divisions: 10,
            label: _rating.round().toString(),
            activeColor: Colors.deepPurple,
            onChanged: (double value) {
              setState(() {
                _rating = value;
              });
            },
          ),
          Text('Current value: ${_rating.round()}'),
          const SizedBox(height: 24),

          // Active Switch
          const Text(
            'Active (Switch)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Row(
            children: [
              const Expanded(child: Text('Is movie active?')),
              Switch(
                value: _isMovieActive,
                activeColor: Colors.deepPurple,
                onChanged: (bool value) {
                  setState(() {
                    _isMovieActive = value;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Genre RadioListTile
          const Text(
            'Genre (RadioListTile)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          RadioListTile<Genre>(
            title: const Text('Action'),
            value: Genre.action,
            groupValue: _selectedGenre,
            activeColor: Colors.deepPurple,
            onChanged: (Genre? value) {
              setState(() {
                _selectedGenre = value!;
              });
            },
          ),
          RadioListTile<Genre>(
            title: const Text('Comedy'),
            value: Genre.comedy,
            groupValue: _selectedGenre,
            activeColor: Colors.deepPurple,
            onChanged: (Genre? value) {
              setState(() {
                _selectedGenre = value!;
              });
            },
          ),
          Text(
            'Selected genre: ${_selectedGenre == Genre.none ? "None" : _selectedGenre == Genre.action ? "Action" : "Comedy"}',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // DatePicker
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _selectDate(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple[50],
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                _selectedDate == null
                    ? 'Open Date Picker'
                    : 'Selected Date: ${_selectedDate!.toLocal()}'.split(' ')[0],
                style: const TextStyle(color: Colors.deepPurple),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
