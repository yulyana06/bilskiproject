import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localeProvider =
StateNotifierProvider<LocaleNotifier, Locale>(
      (ref) => LocaleNotifier(),
);

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en')) {
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    state = Locale(p.getString('lang') ?? 'en');
  }

  Future<void> setLang(String code) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('lang', code);
    state = Locale(code);
  }
}
