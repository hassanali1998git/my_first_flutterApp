import 'package:flutter/material.dart';

class MyTextFaild extends StatelessWidget {
  final bool isTitle;
  final BuildContext context;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  const MyTextFaild(
      {super.key,
      required this.isTitle,
      this.controller,
      this.validator,
      required this.context});

  TextFormField myTextFormFaild() {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: isTitle ? 1 : 10,
      // تحسين شكل المؤشر
      cursorColor: isDark ? Colors.white : Colors.blueAccent,
      style: TextStyle(
          color: isTitle
              ? (isDark
                  ? Colors.black87
                  : Colors.black) // العنوان داخل كارد أبيض دائماً في كودك
              : (isDark ? Colors.white : Colors.black87),
          fontSize: isTitle ? 22 : 18,
          fontWeight: isTitle ? FontWeight.bold : FontWeight.normal),
      decoration: InputDecoration(
        // إخفاء الخط السفلي والإطار الافتراضي
        border: InputBorder.none,
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        hintText: isTitle ? 'العنوان' : 'ابدأ بكتابة الملاحظة هنا',
        hintStyle: TextStyle(
          color: isTitle ? Colors.black38 : Colors.grey,
          fontSize: isTitle ? 22 : 18,
        ),
        prefixIcon:
            isTitle ? Icon(Icons.bookmark_border, color: Colors.black54) : null,
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16, vertical: isTitle ? 12 : 8),
      ),
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
    );
  }

  @override
  Widget build(BuildContext context) {
    // تنسيق الكارد الخاص بالعنوان
    if (isTitle) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9), // لون خلفية فاتح للعنوان
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: myTextFormFaild(),
      );
    }

    // المحتوى يبقى كما هو بدون كارد
    return myTextFormFaild();
  }
}
