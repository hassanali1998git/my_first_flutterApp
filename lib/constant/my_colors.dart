import 'package:flutter/material.dart';

abstract class MTColor {
  // default color
  static const Color defaultColor = Colors.white;
  // 1. أزرق ملكي عميق (للعناصر الأساسية)
  static const Color midnightBlue = Color.fromARGB(255, 28, 40, 51);

  // 2. أحمر مرجاني ناعم (للتنبيهات أو الأزرار الجذابة)
  static const Color softCoral = Color.fromARGB(255, 255, 111, 97);

  // 3. أخضر زمردي هادئ (للنجاح أو القوائم)
  static const Color sageGreen = Color.fromARGB(255, 107, 144, 128);

  // 4. أصفر خردلي معاصر (للتميز)
  static const Color mustardGold = Color.fromARGB(255, 225, 173, 76);

  // 5. بنفسجي لافندر غامق (لمسة فخامة)
  static const Color deepLavender = Color.fromARGB(255, 93, 78, 113);

  // 6. رمادي دافئ (للخلفيات أو النصوص الثانوية)
  static const Color warmGrey = Color.fromARGB(255, 142, 140, 132);

  // 7. وردي بودرة فاتح (للعناصر الرقيقة)
  static const Color powderPink = Color.fromARGB(255, 244, 211, 211);

  // 8. أزرق سماوي باهت (للخلفيات الفاتحة جداً)
  static const Color mistyBlue = Color.fromARGB(255, 201, 214, 223);

  // 9. برتقالي محروق (دافئ وعصري)
  static const Color terracotta = Color.fromARGB(255, 204, 78, 56);

  // 10. أسود فحمي مطفي (بديل مريح للعين عن الأسود الصريح)
  static const Color matteCharcoal = Color.fromARGB(255, 34, 34, 34);

  // Dark Mode
  static const Color darkBackground = Color.fromARGB(255, 18, 18, 18);
  static const Color darkSurface = Color.fromARGB(255, 29, 29, 29);
  static const Color darkPrimary = Color.fromARGB(255, 157, 193, 224);

  // List Color
  static const List<Color> colorBox = [
    defaultColor,
    midnightBlue,
    softCoral,
    sageGreen,
    mustardGold,
    deepLavender,
    warmGrey,
    powderPink,
    mistyBlue,
    terracotta,
    matteCharcoal
  ];
}
