import 'package:app2/constant/my_colors.dart';
import 'package:flutter/material.dart';

abstract class MyTheme {
  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: MTColor.darkPrimary,
      secondary: MTColor.softCoral,

      // بدلاً من background نستخدم surface لكل شيء
      surface: MTColor.darkBackground,

      // يمكنك استخدام surfaceContainer للطبقات التي تظهر فوق الخلفية (مثل البطاقات)
      surfaceContainer: MTColor.darkSurface,

      // ألوان النصوص التي تظهر فوق الخلفية
      onSurface: Colors.white,
      onPrimary: Colors.black,
    ),

    // لا يزال بإمكانك استخدام scaffoldBackgroundColor لتحديد لون الشاشة الأساسي
    scaffoldBackgroundColor: MTColor.darkBackground,

    appBarTheme: AppBarTheme(
      backgroundColor: MTColor.darkSurface,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
  );
  static ThemeData light = ThemeData(
    useMaterial3: true,

    // تخصيص الألوان الأساسية للتطبيق
    colorScheme: ColorScheme.fromSeed(
      seedColor: MTColor.midnightBlue, // اللون المحرك للنظام
      primary: MTColor.midnightBlue,
      secondary: MTColor.terracotta,
      surface: MTColor.mistyBlue, // لون الخلفيات (الحاويات)
      error: MTColor.softCoral,
    ),

    // تخصيص لون الخلفية العامة للتطبيق
    scaffoldBackgroundColor: const Color.fromARGB(255, 245, 245, 245),

    // تخصيص شكل ولون الـ AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: MTColor.midnightBlue,
      foregroundColor: Colors.white, // لون النص والأيقونات في البار
      elevation: 0,
    ),

    // تخصيص النصوص
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: MTColor.matteCharcoal,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(color: MTColor.warmGrey),
    ),
    // تخصيص الأزرار
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: MTColor.sageGreen,
        foregroundColor: Colors.white,
      ),
    ),
  );
}
