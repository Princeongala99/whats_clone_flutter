import 'package:flutter/material.dart';
import 'package:whats_clone/widgets/call_log_tile.dart';

class CallsTabScreen extends StatelessWidget {
  const CallsTabScreen({super.key});

  // Widget pour la tuile "Créer un lien d'appel"
  Widget _buildCreateCallLinkTile(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: () {},
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: theme.colorScheme.primary,
        child: const Icon(Icons.link, color: Colors.white),
      ),
      title: const Text('Créer un lien d\'appel', style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('Partagez un lien pour votre appel WhatsApp', style: theme.textTheme.bodySmall),
    );
  }

  // Widget pour le sous-titre "Récents"
  Widget _buildRecentSubtitle() {
    return const Padding(
      padding: EdgeInsets.only(left: 16.0, top: 16.0, bottom: 8.0),
      child: Text('Récents', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // On utilise un ListView pour afficher tous les éléments
    return ListView(
      children: [
        _buildCreateCallLinkTile(context),
        _buildRecentSubtitle(),
        
        // On génère une liste factice d'appels pour le design
        const CallLogTile(
          name: 'Alice',
          avatarUrl: 'assets/avatar_woman.png',
          time: 'Hier, 22:15',
          callType: CallType.missed,
          wasVideoCall: true,
        ),
        const CallLogTile(
          name: 'Bob',
          avatarUrl: 'assets/avatar_man.png',
          time: 'Hier, 18:30',
          callType: CallType.outgoing,
        ),
        const CallLogTile(
          name: 'Charlie',
          avatarUrl: 'assets/avatar_man.png',
          time: '20 mai, 09:05',
          callType: CallType.incoming,
          wasVideoCall: true,
        ),
        const CallLogTile(
          name: 'Diana',
          avatarUrl: 'assets/avatar_woman.png',
          time: '18 mai, 14:42',
          callType: CallType.incoming,
        ),
        // Ajoutez autant d'appels factices que vous le souhaitez
      ],
    );
  }
}