import 'package:flutter/material.dart';

class CommunitiesTabScreen extends StatelessWidget {
  const CommunitiesTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // --- IMAGE DE PRÉSENTATION ---
          Image.asset(
            'assets/communities.png', // Vous devez trouver et ajouter cette image
            height: 200,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 24),

          // --- TEXTE EXPLICATIF ---
          const Text(
            'Présentation des communautés',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'Organisez facilement vos groupes liés et recevez les annonces. '
            'Vos communautés, comme les quartiers ou les écoles, peuvent maintenant avoir leur propre espace.',
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),

          // --- BOUTON D'ACTION PRINCIPAL ---
          SizedBox(
            width: double.infinity, // Le bouton prend toute la largeur
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text('Créer votre communauté'),
            ),
          ),
        ],
      ),
    );
  }
}