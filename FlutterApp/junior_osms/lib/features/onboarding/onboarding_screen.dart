import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  void nextPage() {
    if (currentIndex < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      finishOnboarding();
    }
  }

  Future<void> finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.onboardingSeenKey, true);

    if (!mounted) return;
    context.go('/role-select');
  }

  Widget buildPage({
    required Color bgColor,
    required String image,
    required String title,
    required Color titleColor,
    required String subtitle,
    required Color buttonColor,
    required String buttonText,
  }) {
    return SafeArea(
      child: Container(
        color: bgColor,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            // TOP BAR (Back + Skip)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                currentIndex > 0
                    ? IconButton(
                        onPressed: () {
                          _controller.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        icon: const Icon(Icons.arrow_back),
                      )
                    : const SizedBox(width: 48),

                TextButton(
                  onPressed: () => context.go('/role-select'),
                  child: Text(
                    "Skip",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            const Spacer(),

            // IMAGE (60% HEIGHT)
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.6,
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // TITLE
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
            ),

            const SizedBox(height: 10),

            // SUBTITLE
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
              ),
            ),

            const Spacer(),

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
                child: Text(
                  buttonText,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // INDICATOR DOTS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                final isActive = index == currentIndex;

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 12 : 10,
                  height: isActive ? 12 : 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? Colors.black : Colors.transparent,
                    border: Border.all(color: Colors.black),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        onPageChanged: (index) => setState(() => currentIndex = index),
        children: [
          buildPage(
            bgColor: const Color(0xFFDBEAFE),
            image: 'assets/images/onboarding-1.png',
            title: 'AI-Powered Growth Reports',
            titleColor: const Color(0xFF1E3A8A),
            subtitle:
                'Child development reports based on daily activities, mood, attendance and health data.',
            buttonColor: const Color(0xFF2563EB), // BLUE (exact)
            buttonText: 'Next',
          ),
          buildPage(
            bgColor: const Color(0xFFFCE7F3),
            image: 'assets/images/onboarding-2.png',
            title: 'Track Every Stage of Development',
            titleColor: const Color(0xFFBE185D),
            subtitle:
                'Child development reports based on daily activities, mood, attendance and health data.',
            buttonColor: const Color(0xFFDB2777), // PINK (exact)
            buttonText: 'Next',
          ),
          buildPage(
            bgColor: const Color(0xFFD1FAE5),
            image: 'assets/images/onboarding-3.png',
            title: 'Understand Your Child Better',
            titleColor: const Color(0xFF166534),
            subtitle:
                'View mood trends, participation levels, and communication progress.',
            buttonColor: const Color(0xFF16A34A), // GREEN (exact)
            buttonText: 'Get Started',
          ),
        ],
      ),
    );
  }
}