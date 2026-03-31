import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../data/services/auth_service.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_button.dart';
import '../../../core/theme/app_colors.dart';

class FpNewPasswordScreen extends StatefulWidget {
  final String userId;
  final String otp;

  const FpNewPasswordScreen({
    super.key,
    required this.userId,
    required this.otp,
  });

  @override
  State<FpNewPasswordScreen> createState() => _FpNewPasswordScreenState();
}

class _FpNewPasswordScreenState extends State<FpNewPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final AuthService _service = AuthService();

  bool isLoading = false;

  Future<void> resetPassword() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final res = await _service.resetPasswordAsync(
      widget.userId,
      widget.otp,
      passwordController.text,
    );

    if (!mounted) return;

    setState(() => isLoading = false);

    if (res.success) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Success"),
          content: const Text("Password reset successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                context.go('/role-select');
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res.message)));
    }
  }

  @override
  void dispose() {
    passwordController.dispose(); // ✅
    confirmController.dispose(); // ✅
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Text(
                  "Set New Password",
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  label: "New Password",
                  hint: "Enter password",
                  prefixIcon: Icons.lock,
                  obscureText: true,
                  controller: passwordController,
                  validator: (v) =>
                      v != null && v.length >= 8 ? null : "Min 8 characters",
                ),

                const SizedBox(height: 15),

                CustomTextField(
                  label: "Confirm Password",
                  hint: "Re-enter password",
                  prefixIcon: Icons.lock,
                  obscureText: true,
                  controller: confirmController,
                  validator: (v) => v == passwordController.text
                      ? null
                      : "Passwords do not match",
                ),

                const SizedBox(height: 20),

                CustomButton(
                  label: "Reset Password",
                  onPressed: resetPassword,
                  isLoading: isLoading,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}