import 'package:flutter/material.dart';

// Un enum pour définir le type d'appel, rend le code plus lisible
enum CallType { incoming, outgoing, missed }

class CallLogTile extends StatelessWidget {
  final String name;
  final String avatarUrl;
  final String time;
  final CallType callType;
  final bool wasVideoCall;

  const CallLogTile({
    super.key,
    required this.name,
    required this.avatarUrl,
    required this.time,
    required this.callType,
    this.wasVideoCall = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Définir l'icône et la couleur en fonction du type d'appel
    IconData statusIcon;
    Color statusColor;

    switch (callType) {
      case CallType.incoming:
        statusIcon = Icons.call_received;
        statusColor = Colors.green;
        break;
      case CallType.outgoing:
        statusIcon = Icons.call_made;
        statusColor = Colors.green;
        break;
      case CallType.missed:
        statusIcon = Icons.call_missed;
        statusColor = Colors.red;
        break;
    }

    return ListTile(
      onTap: () { /* Logique pour rappeler */ },
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: AssetImage(avatarUrl),
      ),
      title: Text(
        name,
        // Le nom d'un appel manqué est en rouge
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: callType == CallType.missed ? Colors.red : theme.textTheme.bodyLarge?.color,
        ),
      ),
      subtitle: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 16),
          const SizedBox(width: 6),
          Text(time, style: theme.textTheme.bodySmall),
        ],
      ),
      // L'icône à droite indique si c'était un appel vidéo ou vocal
      trailing: IconButton(
        icon: Icon(wasVideoCall ? Icons.videocam : Icons.call, color: theme.colorScheme.primary),
        onPressed: () { /* Logique pour rappeler avec le même type d'appel */ },
      ),
    );
  }
}