import 'package:flutter/material.dart';
import 'package:whats_clone/widgets/channel_tile.dart';
import 'package:whats_clone/widgets/status_circle.dart';

class UpdatesTabScreen extends StatelessWidget {
  const UpdatesTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // SingleChildScrollView permet à l'écran de défiler si le contenu est trop long
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- SECTION STATUTS ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Statut', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
              ],
            ),
          ),
          SizedBox(
            height: 100, // Hauteur fixe pour la liste horizontale
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16.0),
              itemCount: 8, // Données factices
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const StatusCircle(
                    name: 'Mon statut',
                    avatarUrl: 'assets/avatar_man.png', // Mettez votre avatar
                    isMyStatus: true,
                  );
                }
                return StatusCircle(
                  name: 'Ami ${index}',
                  avatarUrl: 'assets/avatar_woman.png', // Alternez les avatars
                  hasUnseenUpdates: index % 2 == 0, // Un sur deux a une actu non vue
                );
              },
            ),
          ),
          const Divider(thickness: 1, height: 20),

          // --- SECTION CHAÎNES ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Chaînes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
              ],
            ),
          ),
          // ListView dans un SingleChildScrollView a besoin de ces propriétés
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5, // Données factices
            itemBuilder: (context, index) {
              return ChannelTile(
                name: 'Chaîne de news n°${index + 1}',
                avatarUrl: 'assets/channel_logo.png', // Un logo générique pour les chaînes
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Trouver des chaînes'),
            ),
          )
        ],
      ),
    );
  }
}