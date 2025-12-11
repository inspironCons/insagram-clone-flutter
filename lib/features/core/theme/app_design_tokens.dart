import 'package:flutter/material.dart';

abstract class AppColors {
  // Primary (Tetap sama di kedua mode)
  static const Color primaryBlue = Color(0xFF3797EF);
  static const Color textLink = Color(0xFF3797EF);

  // Dynamic Colors based on Brightness
  static Color primaryBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.black
        : Colors.white;
  }

  static Color textFieldBackground(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF262626)
        : const Color(0xFFFAFAFA);
  }

  static Color border(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF262626) // Atau Color(0xFF363636) agar lebih terlihat
        : const Color(0xFFDBDBDB);
  }

  static Color textPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : Colors.black;
  }
  
  static Color textSecondary(BuildContext context) {
     return Theme.of(context).brightness == Brightness.dark
        ? Colors.grey[400]!
        : Colors.grey[500]!;
  }
}

abstract class AppTextStyles {
  static TextStyle logo(BuildContext context) => TextStyle(
    fontFamily: 'Billabong',
    fontSize: 56,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: AppColors.textPrimary(context),
  );

  static const TextStyle buttonText = TextStyle(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 14,
  );

  static TextStyle bodyText(BuildContext context) => TextStyle(
    color: AppColors.textPrimary(context),
    fontSize: 14,
  );

  static TextStyle hintText(BuildContext context) => TextStyle(
    color: AppColors.textSecondary(context),
    fontSize: 14,
  );

  static const TextStyle linkText = TextStyle(
    color: AppColors.textLink,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );

  static TextStyle footerText(BuildContext context) => TextStyle(
    color: AppColors.textSecondary(context),
    fontSize: 12,
  );

  static const TextStyle footerLinkText = TextStyle(
    color: AppColors.textLink,
    fontWeight: FontWeight.bold,
    fontSize: 12,
  );
}
