import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Auth
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/role_selection_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/forgot_password/fp_enter_id_screen.dart';
import '../../features/auth/forgot_password/fp_enter_otp_screen.dart';
import '../../features/auth/forgot_password/fp_new_password_screen.dart';

// Admin
import '../../features/admin/home/admin_home_screen.dart';
import '../../features/admin/home/edit_school_screen.dart';
import '../../features/admin/profile/admin_profile_screen.dart';
import '../../features/admin/users/create_teacher_screen.dart';
import '../../features/admin/users/create_parent_screen.dart';
import '../../features/admin/students/register_student_screen.dart';
import '../../features/admin/users/user_list_screen.dart';

// Teacher
import '../../features/teacher/home/teacher_home_screen.dart';
import '../../features/teacher/birthday/birthday_screen.dart';
import '../../features/teacher/profile/teacher_profile_screen.dart';

// Parent
import '../../features/parent/home/parent_home_screen.dart';
import '../../features/parent/birthday/parent_birthday_screen.dart';
import '../../features/parent/profile/parent_profile_screen.dart';

// Shared
import '../../features/shared/widgets/app_bottom_nav.dart';
import '../../features/shared/screens/attendance_placeholder_screen.dart';
import '../../features/shared/screens/health_card_placeholder_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',

    routes: [
      // ── AUTH ────────────────────────────────────────────
      GoRoute(path: '/splash',      builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/onboarding',  builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/role-select', builder: (_, __) => const RoleSelectionScreen()),

      GoRoute(
        path: '/login/:role',
        builder: (context, state) {
          final role = state.pathParameters['role']!;
          return LoginScreen(role: role);
        },
      ),

      GoRoute(path: '/forgot-password/id', builder: (_, __) => const FpEnterIdScreen()),

      GoRoute(
        path: '/forgot-password/otp',
        builder: (context, state) {
          final userId = state.extra as String;
          return FpEnterOtpScreen(userId: userId);
        },
      ),

      GoRoute(
        path: '/forgot-password/reset',
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          return FpNewPasswordScreen(
            userId: data['userId'],
            otp: data['otp'],
          );
        },
      ),

      // ── STANDALONE ADMIN SCREENS (outside shell so they push normally) ──
      GoRoute(path: '/create-teacher',   builder: (_, __) => const CreateTeacherScreen()),
      GoRoute(path: '/create-parent',    builder: (_, __) => const CreateParentScreen()),
      GoRoute(path: '/register-student', builder: (_, __) => const RegisterStudentScreen()),
      GoRoute(path: '/users',            builder: (_, __) => const UserListScreen()),
      GoRoute(path: '/edit-school',      builder: (_, __) => const EditSchoolScreen()),

      // ── ADMIN SHELL ─────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: AppBottomNav(
              index: navigationShell.currentIndex,
              onTap: (i) => navigationShell.goBranch(i),
              activeColor: Colors.blue,
            ),
          );
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/admin', builder: (_, __) => const AdminHomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/attendance', builder: (_, __) => const AttendancePlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/health-card', builder: (_, __) => const HealthCardPlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/admin/birthday', builder: (_, __) => const BirthdayScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/admin/profile', builder: (_, __) => const AdminProfileScreen()),
          ]),
        ],
      ),

      // ── TEACHER SHELL ────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: AppBottomNav(
              index: navigationShell.currentIndex,
              onTap: (i) => navigationShell.goBranch(i),
              activeColor: Colors.pink,
            ),
          );
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/teacher', builder: (_, __) => const TeacherHomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/attendance-teacher', builder: (_, __) => const AttendancePlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/health-teacher', builder: (_, __) => const HealthCardPlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/teacher/birthdays', builder: (_, __) => const BirthdayScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/teacher/profile', builder: (_, __) => const TeacherProfileScreen()),
          ]),
        ],
      ),

      // ── PARENT SHELL ─────────────────────────────────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: AppBottomNav(
              index: navigationShell.currentIndex,
              onTap: (i) => navigationShell.goBranch(i),
              activeColor: Colors.green,
            ),
          );
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/parent', builder: (_, __) => const ParentHomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/attendance-parent', builder: (_, __) => const AttendancePlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/health-parent', builder: (_, __) => const HealthCardPlaceholderScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/parent/birthday', builder: (_, __) => const ParentBirthdayScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/parent/profile', builder: (_, __) => const ParentProfileScreen()),
          ]),
        ],
      ),
    ],
  );
}