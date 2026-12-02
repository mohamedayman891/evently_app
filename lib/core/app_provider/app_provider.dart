import 'package:material_ui/material_ui.dart';

class AppProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  bool get isDarkMode => themeMode == ThemeMode.dark;
  bool get isLightMode => themeMode == ThemeMode.light;
  Locale locale = Locale("en");
  bool get isEnglish => locale == Locale("en");
  bool get isArabic => locale == Locale("ar");

  void changeTheme(ThemeMode theme) {
    themeMode = theme;
    notifyListeners();
  }

  void changeLocale(Locale language) {
    locale = language;
    notifyListeners();
  }
}
