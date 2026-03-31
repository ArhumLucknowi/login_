import 'package:flutter/material.dart';

class HealthCardPlaceholderScreen extends StatelessWidget {
  const HealthCardPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Health Card")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/student-health-img.png', height: 120),
            const Text("Coming soon..."),
          ],
        ),
      ),
    );
  }
}