import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/auth_provider.dart';
import '../shared/widgets/custom_text_field.dart';
import '../shared/widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  final String role;
  const LoginScreen({super.key, required this.role});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final userIdController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  bool obscure = true;

  Color getColor() {
    switch (widget.role) {
      case "Parent":
        return const Color(0xFF16A34A);
      case "Teacher":
        return const Color(0xFFEC4899);
      default:
        return const Color(0xFF1A56DB);
    }
  }

  String getImage() {
    switch (widget.role) {
      case "Parent":
        return "assets/images/parent-img.png";
      case "Teacher":
        return "assets/images/teacher-img.png";
      default:
        return "assets/images/school-img.png";
    }
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    final provider = context.read<AuthProvider>();

    final success =
        await provider.loginAsync(userIdController.text, passwordController.text);

    if (!mounted) return;

    if (success) {
      if (widget.role == "Admin") context.go('/admin');
      else if (widget.role == "Teacher") context.go('/teacher');
      else context.go('/parent');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage ?? "Login failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    onPressed: () => context.go('/role-select'),
                    icon: const Icon(Icons.arrow_back),
                  ),
                ),

                Image.asset(getImage(), height: 150),

                Text(
                  "Login as ${widget.role}",
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        label: "User ID",
                        hint: "Enter User ID",
                        prefixIcon: Icons.person,
                        controller: userIdController,
                        validator: (v) =>
                            v == null || v.isEmpty ? "Required" : null,
                      ),
                      const SizedBox(height: 10),
                      CustomTextField(
                        label: "Password",
                        hint: "Enter password",
                        prefixIcon: Icons.lock,
                        controller: passwordController,
                        obscureText: obscure,
                        onToggle: () => setState(() => obscure = !obscure),
                        validator: (v) =>
                            v == null || v.isEmpty ? "Required" : null,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                CustomButton(
                  label: "Login",
                  onPressed: login,
                  isLoading: provider.isLoading,
                  color: getColor(),
                ),

                TextButton(
                  onPressed: () => context.go('/forgot-password/id'),
                  child: const Text("Forgot Password?"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}