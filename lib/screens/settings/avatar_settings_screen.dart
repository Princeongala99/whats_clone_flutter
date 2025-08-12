import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class AvatarSettingsScreen extends StatelessWidget {
  const AvatarSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WhatsAppColors.tealGreenDark,
        foregroundColor: Colors.white,
        title: const Text('Avatar'),
      ),
      body: const Center(
        child: Text('Page de création/modification de l\'Avatar'),
      ),
    );
  }
}