import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class StatusCircle extends StatelessWidget {
  final String name;
  final String avatarUrl;
  final bool isMyStatus;
  final bool hasUnseenUpdates;

  const StatusCircle({
    super.key,
    required this.name,
    required this.avatarUrl,
    this.isMyStatus = false,
    this.hasUnseenUpdates = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // La bordure est verte si il y a des actus non vues, sinon grise
                  border: Border.all(
                    color: hasUnseenUpdates ? WhatsAppColors.tealGreen : Colors.grey.shade600,
                    width: 2.5,
                  ),
                ),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(avatarUrl),
                ),
              ),
              if (isMyStatus)
                Positioned(
                  bottom: 0,
                  right: -5,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(isMyStatus ? 'Mon statut' : name, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}