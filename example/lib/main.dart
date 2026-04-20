import 'package:flutter/material.dart';
import 'package:vector_avatar_generator/vector_avatar_generator.dart';

void main() {
  runApp(const MaterialApp(home: ExamplePage()));
}

class ExamplePage extends StatelessWidget {
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Avatar Generator Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Circular Avatar (Default)',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const AvatarGenerator(
              width: 100,
              height: 100,
              shape: AvatarShape.circular,
            ),
            const SizedBox(height: 40),
            const Text(
              'Square Avatar',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const AvatarGenerator(
              width: 100,
              height: 100,
              shape: AvatarShape.square,
              backgroundColor: Colors.blueGrey,
              foregroundColor: Colors.white,
            ),
            const SizedBox(height: 40),
            const Text(
              'Custom Colors',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const AvatarGenerator(
              width: 80,
              height: 80,
              backgroundColor: Color(0xFFE3F2FD),
              foregroundColor: Color(0xFF1976D2),
            ),
          ],
        ),
      ),
    );
  }
}
