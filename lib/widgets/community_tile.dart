import 'package:flutter/material.dart';

class CommunityTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isNew; // Pour afficher la flèche ou le badge "Nouveau"

  const CommunityTile({
    super.key,
    required this.icon,
    required this.title,
    this.isNew = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: isNew ? null : const Icon(Icons.chevron_right),
    );
  }
}