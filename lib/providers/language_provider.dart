import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  // On commence avec le français par défaut
  Locale _locale = const Locale('fr');

  Locale get locale => _locale;

  void setLocale(Locale locale) {
    // On ne notifie que si la langue change vraiment
    if (_locale != locale) {
      _locale = locale;
      notifyListeners();
    }
  }
}