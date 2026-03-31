import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/teacher_provider.dart';

class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({super.key});

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  final colors = [
    Colors.pink.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
    Colors.orange.shade100
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);

    final p = context.read<TeacherProvider>();
    p.loadTodayBirthdays();
    p.loadUpcomingBirthdays();
    p.loadMonthSummary();
  }

  Widget birthdayCard(dynamic b) {
    final c = colors[Random().nextInt(colors.length)];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(child: Text(b['fullName'][0])),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(b['fullName'],
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold)),
              Text("Class ${b['className']} • Age ${b['age']}"),
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TeacherProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("🎂 Birthdays"),
        bottom: TabBar(
          controller: _tab,
          tabs: const [
            Tab(text: "Today"),
            Tab(text: "This Month"),
            Tab(text: "Summary"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [
          // TODAY
          p.todayBirthdays.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/cake.png', height: 120),
                      const SizedBox(height: 10),
                      const Text("No birthdays today")
                    ],
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children:
                      p.todayBirthdays.map(birthdayCard).toList(),
                ),

          // MONTH
          p.upcomingBirthdays.isEmpty
              ? const Center(child: Text("No more birthdays"))
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children:
                      p.upcomingBirthdays.map(birthdayCard).toList(),
                ),

          // SUMMARY
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              statCard("Celebrated",
                  p.monthSummary?['birthdaysPassed'] ?? 0,
                  Colors.green),
              statCard("Upcoming",
                  p.monthSummary?['birthdaysUpcoming'] ?? 0,
                  Colors.amber),
              const SizedBox(height: 10),
              Text(
                "Total: ${p.monthSummary?['totalThisMonth'] ?? 0}",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget statCard(String title, int value, Color color) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text("$title: $value",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
    );
  }
}