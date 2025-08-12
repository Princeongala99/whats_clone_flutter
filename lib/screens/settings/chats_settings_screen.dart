// lib/screens/settings/chats_settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whats_clone/providers/theme_provider.dart';
import 'package:whats_clone/utils/theme.dart';
import 'package:whats_clone/widgets/settings_tile.dart';

class ChatsSettingsScreen extends StatelessWidget {
  const ChatsSettingsScreen({super.key});

  // Fonction pour afficher le dialogue de sélection de thème
  void _showThemeDialog(BuildContext context) {
    // On récupère le provider ici. 'listen: false' est important car on est
    // dans une fonction, on ne veut pas écouter les changements ici, juste les déclencher.
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: const Text("Choisir un thème"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // On utilise un Consumer pour que les RadioListTile se mettent à jour
              // sans reconstruire tout le dialogue
              Consumer<ThemeProvider>(
                builder: (context, provider, child) {
                  return Column(
                    children: [
                      RadioListTile<ThemeMode>(
                        title: const Text('Clair'),
                        value: ThemeMode.light,
                        groupValue: provider.themeMode,
                        onChanged: (value) {
                          provider.setTheme(value!);
                          Navigator.pop(context);
                        },
                      ),
                      RadioListTile<ThemeMode>(
                        title: const Text('Sombre'),
                        value: ThemeMode.dark,
                        groupValue: provider.themeMode,
                        onChanged: (value) {
                          provider.setTheme(value!);
                          Navigator.pop(context);
                        },
                      ),
                      RadioListTile<ThemeMode>(
                        title: const Text('Thème par défaut du système'),
                        value: ThemeMode.system,
                        groupValue: provider.themeMode,
                        onChanged: (value) {
                          provider.setTheme(value!);
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Discussions")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingsTile(
              icon: Icons.brightness_6,
              title: 'Thème',
              subtitle: 'Clair, Sombre, Défaut du système',
              onTap: () => _showThemeDialog(context),
            ),
            SettingsTile(
              icon: Icons.wallpaper,
              title: 'Fond d\'écran',
              subtitle: '',
              onTap: () {},
            ),
            // ... Ajoutez d'autres options de l'écran "Discussions"
          ],
        ),
      ),
    );
  }
}