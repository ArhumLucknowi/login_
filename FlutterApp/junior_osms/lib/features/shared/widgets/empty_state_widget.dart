import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmptyStateWidget extends StatelessWidget {
  final String? imagePath;
  final IconData? icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateWidget({
    super.key,
    this.imagePath,
    this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (imagePath != null)
            Image.asset(imagePath!, height: 120),
          if (icon != null)
            Icon(icon, size: 60, color: Colors.grey),

          const SizedBox(height: 12),

          Text(title,
              style: GoogleFonts.poppins(
                  fontSize: 16, fontWeight: FontWeight.bold)),

          const SizedBox(height: 6),

          Text(subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.grey)),

          if (actionLabel != null)
            TextButton(onPressed: onAction, child: Text(actionLabel!))
        ],
      ),
    );
  }
}