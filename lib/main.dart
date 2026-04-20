import 'package:flutter/material.dart';
import 'package:vector_avatar_generator/vector_avatar_generator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Avatar Generator Test')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Circular Silhouette
              const AvatarGenerator(
                width: 100,
                height: 100,
              ),
              const SizedBox(height: 20),

              // Square Silhouette with custom colors
              const AvatarGenerator(
                width: 100,
                height: 100,
                shape: AvatarShape.square,
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
              const SizedBox(height: 20),

              // Inside a Container for testing
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const AvatarGenerator(
                  width: 60,
                  height: 60,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
