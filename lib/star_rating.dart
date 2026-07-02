import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StarRatingPage(),
    );
  }
}

class StarRatingPage extends StatefulWidget {
  const StarRatingPage({super.key});
  @override
  State<StarRatingPage> createState() => _StarRatingPageState();
}

class _StarRatingPageState extends State<StarRatingPage> {
  int _rating = 0;

  final List<String> _labels = [
    '',
    'Terrible 😣',
    'Bad 😕',
    'Okay 😐',
    'Good 😊',
    'Amazing! 🤩',
  ];

  final List<Color> _colors = [
    Colors.grey,
    Colors.red,
    Colors.orange,
    Colors.yellow,
    Colors.lightGreen,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Rate Your Experience'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'How would you rate this?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 30),

            // ⭐ Stars Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final filled = index < _rating;
                return GestureDetector(
                  onTap: () => setState(() => _rating = index + 1),
                  child: AnimatedScale(
                    scale: filled ? 1.3 : 1.0,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.elasticOut,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        filled ? Icons.star : Icons.star_border,
                        size: 48,
                        color: filled
                            ? _colors[_rating]
                            : Colors.grey[400],
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Mood label
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _rating == 0 ? 'Tap a star to rate' : _labels[_rating],
                key: ValueKey(_rating),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: _rating == 0 ? Colors.grey : _colors[_rating],
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Reset button
            if (_rating > 0)
              ElevatedButton.icon(
                onPressed: () => setState(() => _rating = 0),
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28, vertical: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}