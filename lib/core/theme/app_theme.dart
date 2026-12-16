import 'package:flutter/material.dart';

abstract final class AppColors {
  static const honey = Color(0xFFFFC857);
  static const coral = Color(0xFFFF7F6A);
  static const pink = Color(0xFFFFA6C9);
  static const sky = Color(0xFFBDEBFF);
  static const cream = Color(0xFFFFF4D6);
  static const cinnamon = Color(0xFF8A4B2A);
}

abstract final class AppTheme {
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.cinnamon,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
  );
}
