import 'package:flutter/material.dart';

class AttendancePlaceholderScreen extends StatelessWidget {
  const AttendancePlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Attendance")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/time-lapse.png', height: 120),
            const Text("Coming soon..."),
            const Text("This feature is being developed by your teammate."),
          ],
        ),
      ),
    );
  }
}