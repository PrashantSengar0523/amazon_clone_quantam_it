// controllers/theme_controller.dart
import 'package:your_gate/utils/constants/enums.dart';
import 'package:your_gate/utils/system_overlay/t_system_overlay_ui.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  final _key = 'appTheme';

  Rx<AppThemeMode> currentTheme = AppThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    currentTheme.value = _loadThemeFromStorage();
  }

  void setTheme(BuildContext context, AppThemeMode mode) {
    currentTheme.value = mode;
    _saveThemeToStorage(mode);
    updateStatusBar(context); // <-- New method
}

void updateStatusBar(BuildContext context) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final Brightness platformBrightness = MediaQuery.of(context).platformBrightness;

    final brightness = (themeMode == ThemeMode.system)
        ? (platformBrightness == Brightness.dark ? Brightness.light : Brightness.dark)
        : (themeMode == ThemeMode.dark ? Brightness.light : Brightness.dark);

    TSystemOverlayUi.setStatusBarTheme(brightness);
  });
}
  AppThemeMode _loadThemeFromStorage() {
    final savedTheme = _box.read(_key);
    switch (savedTheme) {
      case 'light':
        return AppThemeMode.light;
      case 'dark':
        return AppThemeMode.dark;
      default:
        return AppThemeMode.system;
    }
  }

  void _saveThemeToStorage(AppThemeMode mode) {
    _box.write(_key, mode.name);
  }

  ThemeMode get themeMode {
    switch (currentTheme.value) {
      case AppThemeMode.light:
        return ThemeMode.light;
      case AppThemeMode.dark:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
