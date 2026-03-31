import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/auth_provider.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  Widget buildCard(BuildContext context,
      {required String label,
      required String roleValue,
      required String image,
      required Color borderColor}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          context.read<AuthProvider>().setSelectedRole(roleValue);
          context.go('/login/$roleValue');
        },
        child: Container(
          height: 100,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: [
              Image.asset(image, width: 60),
              const SizedBox(width: 20),
              Text(
                label,
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFFEF9C3),
                Color(0xFFDBEAFE),
                Color(0xFFFCE7F3)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                "Junior OSMS",
                style: GoogleFonts.poppins(
                    fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "A smart way to track and support every child's growth",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 14),
              ),
              const SizedBox(height: 40),

              buildCard(context,
                  label: "Parent",
                  roleValue: "Parent",
                  image: "assets/images/parent-img.png",
                  borderColor: const Color(0xFF16A34A)),

              const SizedBox(height: 20),

              buildCard(context,
                  label: "Teacher",
                  roleValue: "Teacher",
                  image: "assets/images/teacher-img.png",
                  borderColor: const Color(0xFFEC4899)),

              const SizedBox(height: 20),

              buildCard(context,
                  label: "School",
                  roleValue: "Admin",
                  image: "assets/images/school-img.png",
                  borderColor: const Color(0xFF1A56DB)),
            ],
          ),
        ),
      ),
    );
  }
}