import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeControler extends ChangeNotifier {
  static const String _themeKey = "app_theme_mode";
  final SharedPreferences _preferences;
  ThemeMode _themeMode;
  ThemeControler._({
    required SharedPreferences prefernces,
    required ThemeMode initialMode,
  }) : _preferences = prefernces,
       _themeMode = initialMode;

  static Future<ThemeControler> create() async {
    final prefernces = await SharedPreferences.getInstance();
    final savedTheme = prefernces.getString(_themeKey);
    // ThemeMode initialMode = ThemeMode.system;
    // if (savedTheme == "light")
    //   initialMode = ThemeMode.light;
    // else if (savedTheme == "dark")
    //   initialMode = ThemeMode.dark;
    // else
    //   initialMode = ThemeMode.system;
    final initialMode = switch (savedTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.light,
    };

    return ThemeControler._(prefernces: prefernces, initialMode: initialMode);
  }

  ThemeMode get themeMode => _themeMode;
  Future<void> changeTheme(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    final value = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _preferences.setString(_themeKey, value);
  }
}
