import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends Cubit<ThemeMode> {
  static const _key = 'theme_mode';
  final SharedPreferences _prefs;

  ThemeController(this._prefs) : super(_loadInitial(_prefs));

  static ThemeMode _loadInitial(SharedPreferences prefs) {
    final saved = prefs.getString(_key);
    return switch (saved) {
      'light'  => ThemeMode.light,
      'dark'   => ThemeMode.dark,
      _        => ThemeMode.system,
    };
  }

  void setLight()  => _update(ThemeMode.light);
  void setDark()   => _update(ThemeMode.dark);
  void setSystem() => _update(ThemeMode.system);

  void toggle() {
    if (state == ThemeMode.dark) {
      _update(ThemeMode.light);
    } else {
      _update(ThemeMode.dark);
    }
  }

  void _update(ThemeMode mode) {
    emit(mode);
    _prefs.setString(_key, mode.name);
  }
}
