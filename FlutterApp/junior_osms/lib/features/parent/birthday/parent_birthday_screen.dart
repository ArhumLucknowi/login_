import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import '../../../providers/parent_provider.dart';

class ParentBirthdayScreen extends StatefulWidget {
  const ParentBirthdayScreen({super.key});

  @override
  State<ParentBirthdayScreen> createState() =>
      _ParentBirthdayScreenState();
}

class _ParentBirthdayScreenState extends State<ParentBirthdayScreen> {
  bool showOverlay = true;

  int calculateAge(DateTime dob) {
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }

  int daysUntilNextBirthday(DateTime dob) {
    final now = DateTime.now();
    DateTime next = DateTime(now.year, dob.month, dob.day);
    if (next.isBefore(now)) {
      next = DateTime(now.year + 1, dob.month, dob.day);
    }
    return next.difference(now).inDays;
  }

  @override
  void initState() {
    super.initState();
    final p = context.read<ParentProvider>();
    p.loadTodayBirthdays();
    p.loadUpcomingBirthdays();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<ParentProvider>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(title: const Text("Birthdays")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                // MY CHILD
                if (p.children.isNotEmpty)
                  ...p.children.map((c) {
                    final age = calculateAge(c.dob);
                    final days = daysUntilNextBirthday(c.dob);

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(c.fullName),
                        subtitle: Text(
                          days == 0
                              ? "Today is their birthday!"
                              : "$days days until next birthday",
                        ),
                        trailing: Text("$age yrs"),
                      ),
                    );
                  }),

                const SizedBox(height: 20),

                const Text("Other Birthdays This Month"),

                if (p.upcomingBirthdays.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: Text("No other birthdays this month"),
                  ),

                ...p.upcomingBirthdays.map((e) => ListTile(
                      title: Text(e['fullName']),
                      subtitle: Text(e['className']),
                    ))
              ],
            ),
          ),
        ),

        // CELEBRATION OVERLAY
        if (p.isChildBirthdayToday && showOverlay)
          GestureDetector(
            onTap: () => setState(() => showOverlay = false),
            child: Container(
              color: Colors.black.withOpacity(0.75),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.network(
                        'https://assets2.lottiefiles.com/packages/lf20_jbrw3hcz.json'),
                    const SizedBox(height: 10),
                    Text(
                      "Happy Birthday ${p.selectedChild?.fullName}!",
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${calculateAge(p.selectedChild!.dob)} years old today!",
                      style: GoogleFonts.poppins(
                          color: Colors.white70),
                    ),
                    const SizedBox(height: 10),
                    const Text("Tap anywhere to continue",
                        style: TextStyle(color: Colors.white70))
                  ],
                ),
              ),
            ),
          )
      ],
    );
  }
}