import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../data/services/auth_service.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_button.dart';
import '../../../core/theme/app_colors.dart';

class FpEnterIdScreen extends StatefulWidget {
  const FpEnterIdScreen({super.key});

  @override
  State<FpEnterIdScreen> createState() => _FpEnterIdScreenState();
}

class _FpEnterIdScreenState extends State<FpEnterIdScreen> {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final AuthService _service = AuthService();

  bool isLoading = false;

  Future<void> sendOtp() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final res = await _service.requestOtpAsync(controller.text);

    if (!mounted) return;

    setState(() => isLoading = false);

    if (res.success) {
      context.go('/forgot-password/otp', extra: controller.text);
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res.message)));
    }
  }

  @override
  void dispose() {
    controller.dispose(); // ✅ IMPORTANT FIX
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.asset("assets/images/loading-1.png", height: 120),

              const SizedBox(height: 20),

              Text(
                "Enter Your User ID",
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "We will send a 6-digit OTP to your registered email address.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(),
              ),

              const SizedBox(height: 20),

              Form(
                key: formKey,
                child: CustomTextField(
                  label: "User ID",
                  hint: "Enter User ID",
                  prefixIcon: Icons.person,
                  controller: controller,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                ),
              ),

              const SizedBox(height: 20),

              CustomButton(
                label: "Send OTP",
                onPressed: sendOtp,
                isLoading: isLoading,
                color: AppColors.primary,
              ),

              const SizedBox(height: 20),

              Text(
                "Your User ID looks like: TCH-SCH001-001 or PAR-SCH001-001",
                style: GoogleFonts.poppins(fontSize: 12),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
      ),
    );
  }
}