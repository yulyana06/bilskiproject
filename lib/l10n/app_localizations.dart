import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    )!;
  }

  static const supportedLocales = [
    Locale('en'),
    Locale('pl'),
  ];

  static const _values = {
    'en': {
      'dark': 'Dark mode',
      'language': 'Language',
      'form': 'User form',
      'name': 'Name',
      'error': 'Enter name',
      'date': 'Select date',
      'submit': 'Submit',
    },
    'pl': {
      'dark': 'Tryb ciemny',
      'language': 'Język',
      'form': 'Formularz',
      'name': 'Imię',
      'error': 'Wpisz imię',
      'date': 'Wybierz datę',
      'submit': 'Zapisz',
    },
  };

  String get(String key) {
    return _values[locale.languageCode]?[key] ??
        _values['en']![key]!;
  }
}
