import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../../../providers/teacher_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';

class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  @override
  void initState() {
    super.initState();
    final p = context.read<TeacherProvider>();
    p.loadProfile();
    p.loadTodayBirthdays();
    p.loadBirthdaysIn3Days();
  }

  String greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return "Good Morning";
    if (h < 17) return "Good Afternoon";
    return "Good Evening";
  }

  Widget shimmer() => Container(
        height: 120,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TeacherProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),
      body: SafeArea(
        child: p.isLoading
            ? ListView(
                padding: const EdgeInsets.all(16),
                children: List.generate(4, (_) => shimmer()),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Greeting Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Colors.pink, Colors.pinkAccent]),
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${greeting()}, ${auth.currentFullName}!",
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "${p.teacherProfile?['className'] ?? ""}",
                            style: GoogleFonts.poppins(
                                color: Colors.white70),
                          ),
                          Text(
                            "${p.teacherProfile?['schoolName'] ?? ""}",
                            style: GoogleFonts.poppins(
                                color: Colors.white70),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Birthday Alert
                    if (p.todayBirthdays.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            const Text("🎂",
                                style: TextStyle(fontSize: 28)),
                            const SizedBox(height: 8),
                            Text(
                              p.todayBirthdays.length == 1
                                  ? "Today is ${p.todayBirthdays[0]['fullName']}'s Birthday!"
                                  : "${p.todayBirthdays.length} students have birthdays today!",
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              p.todayBirthdays
                                  .map((e) => e['fullName'])
                                  .join(", "),
                              style: GoogleFonts.poppins(fontSize: 12),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () =>
                                  context.go('/teacher/birthdays'),
                              child: const Text("View All Birthdays"),
                            )
                          ],
                        ),
                      ),

                    const SizedBox(height: 10),

                    // Upcoming 3 Days
                    if (p.birthdaysIn3Days.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "${p.birthdaysIn3Days.length} birthday(s) in next 3 days",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w500),
                        ),
                      ),

                    const SizedBox(height: 20),

                    // Quick Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        actionCard(Icons.cake, "Birthdays", Colors.pink,
                            () => context.go('/teacher/birthdays')),
                        actionCard(Icons.check, "Attendance",
                            Colors.blue, () {}),
                        actionCard(Icons.favorite, "Health",
                            Colors.green, () {}),
                      ],
                    )
                  ],
                ),
              ),
      ),
    );
  }

  Widget actionCard(
      IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 6),
              Text(label, style: GoogleFonts.poppins(fontSize: 12))
            ],
          ),
        ),
      ),
    );
  }
}