import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final headingLarge = GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static final headingMedium = GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final headingSmall = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static final bodyLarge = GoogleFonts.poppins(fontSize: 16);
  static final bodyMedium = GoogleFonts.poppins(fontSize: 14);
  static final bodySmall = GoogleFonts.poppins(fontSize: 12);

  static final labelBold = GoogleFonts.poppins(
    fontWeight: FontWeight.w600,
  );

  static final buttonText = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static final captionText = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}