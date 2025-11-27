import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rickandmortycharacterslistsa/core/di.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_constants.dart';
import 'package:rickandmortycharacterslistsa/data/services/storage/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storageService = DI.get<StorageService>();

  final RxBool _isDark = false.obs;

  bool get isDark => _isDark.value;
  Brightness get brightness =>
      _isDark.value ? Brightness.dark : Brightness.light;

  @override
  void onInit() {
    super.onInit();
    _loadTheme();
  }

  void _loadTheme() {
    try {
      _isDark.value =
          _storageService.loadBool(key: StorageConstants.themeIsDark) ?? false;
    } catch (e) {
      _isDark.value = false;
    }
  }

  Future<void> toggleTheme() async {
    _isDark.toggle();
    await _saveTheme();
  }

  Future<void> _saveTheme() async {
    try {
      await _storageService.saveBool(
        key: StorageConstants.themeIsDark,
        data: _isDark.value,
      );
    } catch (e) {
      print('Error saving theme: $e');
    }
  }
}
