import 'package:material_ui/material_ui.dart';

abstract final class AppColor {
  // Brand color
  static const Color primary = Color.fromARGB(255, 76,42,178);
  static const Color primaryDark = Color.fromARGB(255, 64, 33, 158);
  static const Color secondary = Color(0xFF8B5CF6);
  //Light Theme
  static const Color lightBackground = Color(0xFFF8F9FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF151A2B);
  static const Color lightTextSecondary = Color(0xFF747B8C);
  static const Color lightBorder = Color(0xFFE5E7EB);
  //Dark Theme
  static const Color darkBackground = Color(0xFF080B16);
  static const Color darkSurface = Color(0xFF151A28);
  static const Color darkSurfaceElevated = Color(0xFF20263A);
  static const Color darkText = Color(0xFFF7F7FA);
  static const Color darkTextSecondary = Color(0xFFA7AEC0);
  static const Color darkBorder = Color(0xFF30384F);
  //Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
}
