import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart'; // Importer nos couleurs

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // On garde la couleur de fond verte
        backgroundColor: WhatsAppColors.tealGreenDark,
        // On force la couleur du texte et des icônes à être blanche
        foregroundColor: Colors.white,
        title: const Text('Compte'),
      ),
      body: const Center(
        child: Text('Page des paramètres du Compte'),
      ),
    );
  }
}