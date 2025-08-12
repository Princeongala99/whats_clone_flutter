import 'package:flutter/material.dart';

// 1. Importer l'écran de destination
import 'package:whats_clone/screens/chat_screen.dart';

// 2. Importer les widgets utilisés
import 'package:whats_clone/widgets/chat_tile.dart';
import 'package:whats_clone/widgets/filter_pill.dart';

class ChatsTabScreen extends StatefulWidget {
  const ChatsTabScreen({super.key});

  @override
  State<ChatsTabScreen> createState() => _ChatsTabScreenState();
}

class _ChatsTabScreenState extends State<ChatsTabScreen> {
  // Liste des filtres disponibles
  final List<String> _filters = ["Tous", "Non lus", "Contacts", "Groupes"];
  // Index pour savoir quel filtre est sélectionné
  int _selectedFilterIndex = 0;

  // Fonction pour construire la barre de filtres
  Widget _buildFilterBar() {
    return SizedBox(
      height: 50, // Hauteur fixe pour la barre de filtres
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          // On utilise le widget FilterPill qui est maintenant compatible avec les thèmes
          return FilterPill(
            label: _filters[index],
            isSelected: _selectedFilterIndex == index,
            onTap: () {
              setState(() {
                _selectedFilterIndex = index;
                // TODO: Ajouter la logique pour filtrer la liste de chats
              });
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // La page est une colonne avec la barre de filtres et la liste
    return Column(
      children: [
        _buildFilterBar(),
        // Expanded permet à la ListView de prendre toute la place restante
        Expanded(
          child: ListView.builder(
            itemCount: 15, // Nombre de conversations pour l'exemple
            itemBuilder: (context, index) {
              // On définit les données factices pour chaque tuile
              final String avatarUrl = index % 2 == 0 ? 'assets/avatar_man.png' : 'assets/avatar_woman.png';
              final String name = "Ami(e) n°${index + 1}";

              // 3. On utilise le ChatTile avec son paramètre `onTap`
              return ChatTile(
                avatarUrl: avatarUrl,
                name: name,
                lastMessage: "Clique ici pour ouvrir la conversation.",
                time: "15:0${9 - (index % 10)}",
                unreadCount: index % 3 == 0 ? index + 1 : 0,
                onTap: () {
                  // 4. L'action `onTap` déclenche la navigation
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // On construit le ChatScreen avec les données de la tuile
                      builder: (context) => ChatScreen(
                        name: name,
                        avatarUrl: avatarUrl,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}