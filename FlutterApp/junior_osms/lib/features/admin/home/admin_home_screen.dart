import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../providers/admin_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  @override
  void initState() {
    super.initState();
    final p = context.read<AdminProvider>();
    p.loadStats();
    p.loadSchoolInfo();
  }

  Widget statCard(String label, dynamic value) {
    return Expanded(
      child: Container(
        height: 90,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6)
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("$value",
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(label, style: GoogleFonts.poppins(fontSize: 12))
          ],
        ),
      ),
    );
  }

  Widget actionCard(String title, Color color, IconData icon, String route) {
    return InkWell(
      onTap: () => context.go(route),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.white),
            const SizedBox(height: 10),
            Text(title,
                style: GoogleFonts.poppins(
                    color: Colors.white, fontWeight: FontWeight.w600))
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final admin = context.watch<AdminProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Junior OSMS"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.school),
          )
        ],
      ),
      body: SafeArea(
        child: admin.isLoading && admin.schoolStats == null
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Welcome Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Colors.blue, Colors.indigo]),
                        borderRadius:
                            BorderRadius.all(Radius.circular(16)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, ${auth.currentFullName}!",
                            style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            admin.schoolInfo?['schoolName'] ?? "",
                            style: GoogleFonts.poppins(
                                color: Colors.white70),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            DateFormat.yMMMMd().format(DateTime.now()),
                            style: GoogleFonts.poppins(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Stats
                    Row(
                      children: [
                        statCard("Teachers",
                            admin.schoolStats?['teacherCount'] ?? 0),
                        statCard("Students",
                            admin.schoolStats?['studentCount'] ?? 0),
                        statCard("Parents",
                            admin.schoolStats?['parentCount'] ?? 0),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Actions
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        actionCard("Create Teacher", Colors.blue,
                            Icons.school, "/create-teacher"),
                        actionCard("Create Parent", Colors.green,
                            Icons.people, "/create-parent"),
                        actionCard("Register Student", Colors.purple,
                            Icons.child_care, "/register-student"),
                        actionCard("User List", Colors.orange,
                            Icons.list, "/users"),
                      ],
                    )
                  ],
                ),
              ),
      ),
    );
  }
}