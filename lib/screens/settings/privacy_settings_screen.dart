import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class PrivacySettingsScreen extends StatelessWidget {
  const PrivacySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WhatsAppColors.tealGreenDark,
        foregroundColor: Colors.white,
        title: const Text('Confidentialité'),
      ),
      body: const Center(
        child: Text('Page des paramètres de Confidentialité'),
      ),
    );
  }
}