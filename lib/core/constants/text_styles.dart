import 'package:flutter/material.dart';
import 'app_sizes.dart';
import 'colors.dart';

class AppTextStyles {
  // Titles
  static TextStyle titleLarge(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 24, 28, 32),
    fontWeight: FontWeight.bold,
    color: AppColor.textcolor,
  );

  static TextStyle sectionTitle(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 20, 24, 28),
    fontWeight: FontWeight.w600,
    color: AppColor.Kpraymarycolor,
  );
  static TextStyle cardTitle(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 16.0, 18.0, 20.0),
    fontWeight: FontWeight.w600,
    color: AppColor.Kpraymarycolor,
  );

  static TextStyle cardBody(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 12.0, 14.0, 16.0),
    color: Colors.grey[600],
    height: 1.5,
  );

  // Form
  static TextStyle formTitle(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 22, 26, 30),
    fontWeight: FontWeight.bold,
    color: AppColor.Ksecandcolor,
  );

  // Buttons
  static TextStyle buttonText(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 16, 18, 20),
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Body
  static TextStyle bodyMedium(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 14, 16, 18),
    color: AppColor.textSecondary,
  );

  // Links
  static TextStyle linkText(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 14, 16, 18),
    color: Colors.blue,
    decoration: TextDecoration.underline,
  );

  // AppBar
  static TextStyle appBarText(BuildContext context) => TextStyle(
    fontSize: AppSizes.responsiveValue(context, 14, 16, 18),
    fontWeight: FontWeight.bold,
    color: Colors.black87,
  );
}