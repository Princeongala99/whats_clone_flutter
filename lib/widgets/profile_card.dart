// lib/widgets/profile_card.dart
import 'package:flutter/material.dart';
import 'package:whats_clone/screens/profile_screen.dart'; // Importer la nouvelle page
import 'package:whats_clone/utils/theme.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    // On récupère le thème pour les couleurs dynamiques
    final theme = Theme.of(context);

    return InkWell(
      // La redirection se fait ici !
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundImage: AssetImage('assets/avatar_man.png'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // On utilise le style du thème pour le nom
                  Text(
                    'Votre Nom',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  // On utilise le style du thème pour le statut
                  Text(
                    'Votre statut personnalisé ici...',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () { /* TODO: Afficher le QR code */ },
              // L'icône du QR code utilise la couleur primaire du thème
              icon: Icon(Icons.qr_code, color: theme.colorScheme.primary),
            ),
          ],
        ),
      ),
    );
  }
}