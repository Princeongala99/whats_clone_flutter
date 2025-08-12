import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class NotificationsSettingsScreen extends StatelessWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WhatsAppColors.tealGreenDark,
        foregroundColor: Colors.white,
        title: const Text('Notifications'),
      ),
      body: const Center(
        child: Text('Page des paramètres de Notifications'),
      ),
    );
  }
}