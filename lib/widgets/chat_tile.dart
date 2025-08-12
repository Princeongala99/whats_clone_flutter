import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class ChatTile extends StatelessWidget {
  final String name;
  final String lastMessage;
  final String time;
  final String avatarUrl;
  final int unreadCount;
  final VoidCallback onTap;

  const ChatTile({
    super.key,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarUrl,
    this.unreadCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadColor = theme.brightness == Brightness.dark 
      ? WhatsAppColors.tealGreen 
      : theme.colorScheme.primary;

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 25,
        backgroundImage: AssetImage(avatarUrl), 
      ),
      
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
      ),

      subtitle: Text(
        lastMessage,
        style: TextStyle(color: theme.textTheme.bodySmall?.color, fontSize: 14),
        overflow: TextOverflow.ellipsis,
      ),

      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: TextStyle(
              color: unreadCount > 0 ? unreadColor : theme.textTheme.bodySmall?.color,
              fontSize: 12,
              fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (unreadCount > 0) ...[
            const SizedBox(height: 5),
            CircleAvatar(
              radius: 10,
              backgroundColor: unreadColor,
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            )
          ]
        ],
      ),
    );
  }
}