import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferences _prefs;

  static const String _themeKey = 'theme_mode';

  ThemeCubit(this._prefs) : super(ThemeMode.system) {
    _loadTheme();
  }

  // ── Load saved theme on startup ───────────────
  void _loadTheme() {
    final savedTheme = _prefs.getString(_themeKey);
    switch (savedTheme) {
      case 'light':
        emit(ThemeMode.light);
        break;
      case 'dark':
        emit(ThemeMode.dark);
        break;
      default:
        emit(ThemeMode.system);
    }
  }

  // ── Toggle between light and dark ─────────────
  Future<void> toggleTheme() async {
    if (state == ThemeMode.dark) {
      await _prefs.setString(_themeKey, 'light');
      emit(ThemeMode.light);
    } else {
      await _prefs.setString(_themeKey, 'dark');
      emit(ThemeMode.dark);
    }
  }

  // ── Set specific theme ────────────────────────
  Future<void> setTheme(ThemeMode mode) async {
    switch (mode) {
      case ThemeMode.light:
        await _prefs.setString(_themeKey, 'light');
        break;
      case ThemeMode.dark:
        await _prefs.setString(_themeKey, 'dark');
        break;
      default:
        await _prefs.remove(_themeKey);
    }
    emit(mode);
  }

  bool get isDark => state == ThemeMode.dark;
}