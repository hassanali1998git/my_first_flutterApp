import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  // استقبال الحالة الابتدائية من الخارج لمنع الوميض
  ThemeCubit(super.initialTheme);

  void toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    if (state == ThemeMode.light) {
      emit(ThemeMode.dark);
      await prefs.setBool('isDark', true);
    } else {
      emit(ThemeMode.light);
      await prefs.setBool('isDark', false);
    }
  }
}
