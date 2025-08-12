import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whats_clone/providers/theme_provider.dart';
import 'package:whats_clone/screens/home_screen.dart';
import 'package:whats_clone/utils/theme.dart';

void main() {
  // On revient à un seul Provider pour le thème
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      // On retire toutes les lignes liées à la localisation
      title: 'WhatsApp Clone', // On remet un titre codé en dur
      debugShowCheckedModeBanner: false,
      
      // La configuration des thèmes reste la même
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: WhatsAppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: WhatsAppColors.background,
          foregroundColor: WhatsAppColors.grey,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: WhatsAppColors.background,
          indicatorColor: WhatsAppColors.otherMessageBubble,
        ),
        colorScheme: const ColorScheme.dark(primary: WhatsAppColors.tealGreen),
      ),
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Colors.grey.shade200,
        ),
        colorScheme: const ColorScheme.light(primary: WhatsAppColors.tealGreen),
      ),
      themeMode: themeProvider.themeMode,
      home: const HomeScreen(),
    );
  }
}