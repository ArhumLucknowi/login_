import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../providers/parent_provider.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  @override
  void initState() {
    super.initState();
    final p = context.read<ParentProvider>();
    p.loadChildren();
    p.checkChildBirthday();
  }

  int calculateAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ParentProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF0FDF4),
      body: SafeArea(
        child: p.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // CHILD SELECTOR
                    if (p.children.length > 1)
                      SizedBox(
                        height: 40,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: p.children.map((c) {
                            final selected =
                                c.studentId == p.selectedChild?.studentId;

                            return GestureDetector(
                              onTap: () => p.selectChild(c),
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? Colors.green
                                      : Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  c.fullName,
                                  style: GoogleFonts.poppins(
                                      color: selected
                                          ? Colors.white
                                          : Colors.black),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                    const SizedBox(height: 16),

                    // CHILD CARD
                    if (p.selectedChild != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                              colors: [Colors.green, Colors.teal]),
                          borderRadius:
                              BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              child:
                                  Text(p.selectedChild!.fullName[0]),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              p.selectedChild!.fullName,
                              style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "${p.selectedChild!.className}-${p.selectedChild!.section}",
                              style: GoogleFonts.poppins(
                                  color: Colors.white70),
                            ),
                            Text(
                              "Age: ${calculateAge(p.selectedChild!.dob)}",
                              style: GoogleFonts.poppins(
                                  color: Colors.white70),
                            ),
                            Text(
                              "ID: ${p.selectedChild!.studentId}",
                              style: GoogleFonts.poppins(
                                  color: Colors.white70),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 20),

                    // BIRTHDAY BANNER
                    if (p.isChildBirthdayToday)
                      GestureDetector(
                        onTap: () => context.go('/parent/birthday'),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [Colors.amber, Colors.orange]),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              const Text("🎈🎉",
                                  style: TextStyle(fontSize: 28)),
                              const SizedBox(height: 6),
                              Text(
                                "Happy Birthday ${p.selectedChild!.fullName}!",
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 500.ms)
                            .scale(begin: const Offset(0.9, 0.9)),
                      ),

                    const SizedBox(height: 20),

                    // QUICK TILES
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        tile("Attendance", Icons.check,
                            Colors.blue, () {}),
                        tile("Birthdays", Icons.cake,
                            Colors.orange,
                            () => context.go('/parent/birthday')),
                        tile("Health Card", Icons.favorite,
                            Colors.green, () {}),
                      ],
                    )
                  ],
                ),
              ),
      ),
    );
  }

  Widget tile(String label, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 6),
              Text(label,
                  style: GoogleFonts.poppins(
                      fontSize: 12, fontWeight: FontWeight.w500))
            ],
          ),
        ),
      ),
    );
  }
}