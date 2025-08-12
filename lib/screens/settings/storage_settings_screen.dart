import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class StorageSettingsScreen extends StatelessWidget {
  const StorageSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WhatsAppColors.tealGreenDark,
        foregroundColor: Colors.white,
        title: const Text('Stockage et données'),
      ),
      body: const Center(
        child: Text('Page des paramètres de Stockage et données'),
      ),
    );
  }
}