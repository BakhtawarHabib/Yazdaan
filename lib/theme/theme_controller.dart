import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  // Getter for current theme mode
  ThemeMode get theme => isDarkMode ? ThemeMode.dark : ThemeMode.light;

  // Getter for current theme bool
  bool get isDarkMode => _box.read(_key) ?? false;

  // Toggle and save
  void toggleTheme() {
    _box.write(_key, !isDarkMode);
    update(); // refresh UI
  }
}
