// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  // Par défaut, on utilise le thème du système.
  ThemeMode _themeMode = ThemeMode.system;

  // Getter pour permettre aux autres parties de l'app de lire le thème actuel.
  ThemeMode get themeMode => _themeMode;

  // Setter pour changer le thème.
  void setTheme(ThemeMode themeMode) {
    _themeMode = themeMode;
    // C'est la ligne la plus importante !
    // Elle notifie tous les "auditeurs" que l'état a changé,
    // ce qui déclenchera la reconstruction des widgets concernés.
    notifyListeners();
  }
}