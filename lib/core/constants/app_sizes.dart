// lib/core/constants/app_sizes.dart
import 'package:flutter/material.dart';

class AppSizes {
  // Responsive methods
  static double responsiveWidth(BuildContext context, double ratio) =>
      MediaQuery.of(context).size.width * ratio;

  static double responsiveHeight(BuildContext context, double ratio) =>
      MediaQuery.of(context).size.height * ratio;

  static double responsiveValue(BuildContext context, double mobile, double tablet, double desktop) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) return mobile;
    if (width < 900) return tablet;
    return desktop;
  }

  // Icon sizes
  static double get iconSizeMedium => 40.0;

  // Padding
  static EdgeInsetsGeometry defaultPadding(BuildContext context) =>
      EdgeInsets.symmetric(
        horizontal: responsiveWidth(context, 0.05),
        vertical: responsiveHeight(context, 0.02),
      );
  static EdgeInsets itemMargin(BuildContext context) => EdgeInsets.symmetric(
    horizontal: responsiveWidth(context, 0.02),
    vertical: responsiveHeight(context, 0.01),
  );

  static double iconSize(BuildContext context) =>
      responsiveValue(context, 30.0, 35.0, 40.0);

  static EdgeInsets textPadding(BuildContext context) => EdgeInsets.all(
    responsiveValue(context, 8.0, 10.0, 12.0),
  );
  // AppBar
  static double appBarHeight(BuildContext context) =>
      responsiveValue(context, 60, 70, 80);
}