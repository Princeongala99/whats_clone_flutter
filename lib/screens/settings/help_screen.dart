import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: WhatsAppColors.tealGreenDark,
        foregroundColor: Colors.white,
        title: const Text('Aide'),
      ),
      body: const Center(
        child: Text('Page du Centre d\'aide'),
      ),
    );
  }
}