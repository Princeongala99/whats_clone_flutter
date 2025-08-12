import 'package:flutter/material.dart';

// 1. Importer les widgets personnalisés et toutes les pages de destination
import 'package:whats_clone/widgets/profile_card.dart';
import 'package:whats_clone/widgets/settings_tile.dart';
import 'package:whats_clone/screens/settings/account_settings_screen.dart';
import 'package:whats_clone/screens/settings/chats_settings_screen.dart';
// NOTE: Créez des fichiers factices pour les imports suivants si ce n'est pas déjà fait :
import 'package:whats_clone/screens/settings/privacy_settings_screen.dart';
import 'package:whats_clone/screens/settings/avatar_settings_screen.dart';
import 'package:whats_clone/screens/settings/notifications_settings_screen.dart';
import 'package:whats_clone/screens/settings/storage_settings_screen.dart';
import 'package:whats_clone/screens/settings/help_screen.dart';
import 'package:whats_clone/screens/profile_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // Fonction pour afficher un dialogue (exemple pour la langue)
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // Le dialogue s'adapte automatiquement au thème (clair/sombre)
        return AlertDialog(
          title: const Text("Langue de l'application"),
          content: const Text("Choisissez la langue de l'application."),
          actions: <Widget>[
            TextButton(
              // Utilise la couleur primaire du thème actuel
              child: Text("ANNULER", style: TextStyle(color: Theme.of(context).colorScheme.primary)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text("OK", style: TextStyle(color: Theme.of(context).colorScheme.primary)),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  // Fonction pour simuler une action de partage
  void _showInviteAction(BuildContext context) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ouverture de la feuille de partage...'),
          duration: Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Le style de l'AppBar est entièrement géré par le thème dans main.dart
        title: const Text('Paramètres'),
      ),
      // SingleChildScrollView est essentiel pour que l'écran soit scrollable
      // sur les petits appareils.
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Carte de Profil ---
            const ProfileCard(),
            const Divider(height: 1),

            // --- Liste Principale des Paramètres ---
            SettingsTile(
              icon: Icons.key,
              title: 'Compte',
              subtitle: 'Notifications de sécurité, changer de numéro',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountSettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.lock,
              title: 'Confidentialité',
              subtitle: 'Bloquer des contacts, messages éphémères',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacySettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.face, // Icône pour l'Avatar
              title: 'Avatar',
              subtitle: 'Créer, modifier, photo de profil',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AvatarSettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.chat,
              title: 'Discussions',
              subtitle: 'Thème, fonds d\'écran, historique des discussions',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatsSettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.notifications,
              title: 'Notifications',
              subtitle: 'Sons des messages, groupes et appels',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsSettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.data_usage,
              title: 'Stockage et données',
              subtitle: 'Utilisation du réseau, téléchargement auto.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StorageSettingsScreen())),
            ),
            SettingsTile(
              icon: Icons.language,
              title: 'Langue de l\'application',
              subtitle: 'Français (langue du téléphone)', // Doit être dynamique dans une vraie app
              onTap: () => _showLanguageDialog(context),
            ),
            
            const SizedBox(height: 20),
            const Divider(height: 1),
            const SizedBox(height: 10),

            // --- Section d'Aide ---
            SettingsTile(
              icon: Icons.help_outline,
              title: 'Aide',
              subtitle: 'Centre d\'aide, nous contacter, politique de conf.',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpScreen())),
            ),
            SettingsTile(
              icon: Icons.group,
              title: 'Inviter un contact',
              subtitle: '',
              onTap: () => _showInviteAction(context),
            ),

            // --- Pied de page "from Meta" ---
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30.0),
              child: Column(
                children: [
                  Text('from', style: Theme.of(context).textTheme.bodySmall),
                  Text(
                    'Ir Prince ongala',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}