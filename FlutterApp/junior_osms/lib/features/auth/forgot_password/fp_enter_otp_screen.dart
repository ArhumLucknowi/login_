import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:go_router/go_router.dart';
import '../../../data/services/auth_service.dart';
import '../../../core/theme/app_colors.dart';

class FpEnterOtpScreen extends StatefulWidget {
  final String userId;
  const FpEnterOtpScreen({super.key, required this.userId});

  @override
  State<FpEnterOtpScreen> createState() => _FpEnterOtpScreenState();
}

class _FpEnterOtpScreenState extends State<FpEnterOtpScreen> {
  String otp = "";
  int seconds = 60;
  Timer? timer;
  final AuthService _service = AuthService();

  final TextEditingController otpController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    seconds = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds == 0) {
        t.cancel();
      } else {
        setState(() => seconds--);
      }
    });
  }

  Future<void> verifyOtp() async {
    setState(() => isLoading = true);

    final res = await _service.verifyOtpAsync(widget.userId, otp);

    if (!mounted) return;

    setState(() => isLoading = false);

    if (res.success) {
      context.go('/forgot-password/reset',
          extra: {"userId": widget.userId, "otp": otp});
    } else {
      otpController.clear();
      setState(() => otp = "");
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res.message)));
    }
  }

  Future<void> resendOtp() async {
    await _service.requestOtpAsync(widget.userId);
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel(); // ✅ IMPORTANT FIX
    otpController.dispose(); // ✅ IMPORTANT FIX
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                "Check Your Email",
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text(
                "A 6-digit OTP has been sent to your registered email. It expires in 5 minutes.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(),
              ),

              const SizedBox(height: 20),

              PinCodeTextField(
                appContext: context,
                length: 6,
                controller: otpController,
                onChanged: (v) => otp = v,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeColor: AppColors.primary,
                  selectedColor: AppColors.primary,
                  inactiveColor: AppColors.primary.withOpacity(0.3),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: otp.length == 6 && !isLoading ? verifyOtp : null,
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Verify OTP"),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: seconds == 0 ? resendOtp : null,
                child: Text(
                  seconds == 0
                      ? "Resend OTP"
                      : "00:${seconds.toString().padLeft(2, '0')} Resend OTP",
                  style: GoogleFonts.poppins(),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}