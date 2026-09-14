import 'package:flutter/material.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF201C2B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: const Text('Appel'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 58,
              backgroundColor: Color(0xFFE5E1FF),
              child: Icon(Icons.person, size: 64, color: Color(0xFF5149D9)),
            ),
            const SizedBox(height: 24),
            Text(
              username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Appel en préparation',
              style: TextStyle(color: Color(0xFFCCC8D8), fontSize: 16),
            ),
            const SizedBox(height: 48),
            IconButton.filled(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.call_end_rounded),
              iconSize: 32,
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFFD94F5F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
              tooltip: 'Raccrocher',
            ),
          ],
        ),
      ),
    );
  }
}
