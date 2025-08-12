// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Section de la photo de profil
            Center(
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage('assets/avatar_man.png'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, color: Colors.white),
                        onPressed: () { /* Logique pour changer la photo */ },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Section Nom
            _buildProfileItem(
              context,
              icon: Icons.person,
              title: 'Nom',
              value: 'Votre Nom', // À remplacer par les données utilisateur
              onTap: () { /* Logique pour modifier le nom */ },
            ),

            // Section Actu (Statut)
            _buildProfileItem(
              context,
              icon: Icons.info_outline,
              title: 'Actu',
              value: 'Votre statut personnalisé ici...', // À remplacer
              onTap: () { /* Logique pour modifier le statut */ },
            ),

            // Section Numéro de téléphone
            _buildProfileItem(
              context,
              icon: Icons.call,
              title: 'Tél.',
              value: '+33 6 12 34 56 78', // À remplacer
              onTap: null, // Non modifiable
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper pour créer une ligne de profil
  Widget _buildProfileItem(BuildContext context, {required IconData icon, required String title, required String value, VoidCallback? onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Theme.of(context).textTheme.bodySmall?.color),
      title: Text(title, style: TextStyle(color: Theme.of(context).textTheme.bodySmall?.color, fontSize: 14)),
      subtitle: Text(value, style: Theme.of(context).textTheme.bodyLarge),
      trailing: onTap != null ? Icon(Icons.edit, color: Theme.of(context).colorScheme.primary) : null,
    );
  }
}