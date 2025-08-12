import 'package:flutter/material.dart';
import 'package:whats_clone/screens/settings_screen.dart';
import 'package:whats_clone/screens/tabs/calls_tab_screen.dart';
import 'package:whats_clone/screens/tabs/chats_tab_screen.dart';
import 'package:whats_clone/screens/tabs/communities_tab_screen.dart';
import 'package:whats_clone/screens/tabs/updates_tab_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0; 

  static const List<Widget> _screens = <Widget>[
    ChatsTabScreen(),
    UpdatesTabScreen(),
    CommunitiesTabScreen(),
    CallsTabScreen(),
  ];

  void _onMenuSelection(String value) {
    switch (value) {
      case 'settings':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SettingsScreen()),
        );
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Action non implémentée : $value')),
        );
        break;
    }
  }

  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        onPressed: () { /* Logique caméra */ },
        icon: const Icon(Icons.camera_alt_outlined),
      ),
      if (_selectedIndex != 2)
        IconButton(
          onPressed: () { /* Logique recherche */ },
          icon: const Icon(Icons.search),
        ),
      PopupMenuButton<String>(
        onSelected: _onMenuSelection,
        itemBuilder: (context) => _buildMenuItems(),
      ),
    ];
  }

  List<PopupMenuEntry<String>> _buildMenuItems() {
    switch (_selectedIndex) {
      case 0: // Onglet Discussions
        return [
          const PopupMenuItem<String>(value: 'new_group', child: Text('Nouveau groupe')),
          const PopupMenuItem<String>(value: 'new_broadcast', child: Text('Nouvelle diffusion')),
          const PopupMenuItem<String>(value: 'linked_devices', child: Text('Appareils connectés')),
          const PopupMenuItem<String>(value: 'starred_messages', child: Text('Messages importants')),
          const PopupMenuDivider(),
          const PopupMenuItem<String>(value: 'settings', child: Text('Paramètres')),
        ];
      case 3: // Onglet Appels
        return [
          const PopupMenuItem<String>(value: 'clear_call_log', child: Text('Effacer le journal d\'appels')),
          const PopupMenuItem<String>(value: 'settings', child: Text('Paramètres')),
        ];
      default: // Pour Actus et Communautés
        return [
          const PopupMenuItem<String>(value: 'settings', child: Text('Paramètres')),
        ];
    }
  }

  Widget? _buildFloatingActionButton() {
    switch (_selectedIndex) {
      case 0: // Onglet Discussions
        return FloatingActionButton(
          onPressed: () { /* Naviguer vers la liste de contacts */ },
          child: const Icon(Icons.chat),
        );
      case 1: // Onglet Actus
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton.small(
              onPressed: () { /* Créer un statut texte */ },
              heroTag: 'text_status',
              child: const Icon(Icons.edit),
            ),
            const SizedBox(height: 16),
            FloatingActionButton(
              onPressed: () { /* Ouvrir la caméra pour un statut */ },
              heroTag: 'camera_status',
              child: const Icon(Icons.camera_alt),
            ),
          ],
        );
      case 3: // Onglet Appels
        return FloatingActionButton(
          onPressed: () { /* Naviguer vers la liste de contacts pour un appel */ },
          child: const Icon(Icons.add_ic_call),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WhatsApp'),
        actions: _buildAppBarActions(),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      floatingActionButton: _buildFloatingActionButton(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            selectedIcon: Icon(Icons.chat),
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Discussions',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.update),
            icon: Icon(Icons.update_outlined),
            label: 'Actus',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.groups),
            icon: Icon(Icons.groups_outlined),
            label: 'Communautés',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.call),
            icon: Icon(Icons.call_outlined),
            label: 'Appels',
          ),
        ],
      ),
    );
  }
}