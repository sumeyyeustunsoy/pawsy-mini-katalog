import 'package:flutter/widgets.dart';

class AppSettings {
  const AppSettings({
    required this.isDark,
    required this.isEnglish,
    required this.onDarkChanged,
    required this.onLanguageChanged,
  });

  final bool isDark;
  final bool isEnglish;
  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<bool> onLanguageChanged;
}

class AppSettingsScope extends InheritedWidget {
  const AppSettingsScope({
    required this.isDark,
    required this.isEnglish,
    required this.onDarkChanged,
    required this.onLanguageChanged,
    required super.child,
  });

  final bool isDark;
  final bool isEnglish;
  final ValueChanged<bool> onDarkChanged;
  final ValueChanged<bool> onLanguageChanged;

  static AppSettings of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppSettingsScope>()!;
    return AppSettings(
      isDark: scope.isDark,
      isEnglish: scope.isEnglish,
      onDarkChanged: scope.onDarkChanged,
      onLanguageChanged: scope.onLanguageChanged,
    );
  }

  @override
  bool updateShouldNotify(AppSettingsScope oldWidget) =>
      isDark != oldWidget.isDark || isEnglish != oldWidget.isEnglish;
}
