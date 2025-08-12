import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import pour le formatage des dates
import 'package:whats_clone/widgets/chat_input_bar.dart';
import 'package:whats_clone/widgets/message_bubble.dart';

// 1. Conversion en StatefulWidget
class ChatScreen extends StatefulWidget {
  final String name;
  final String avatarUrl;

  const ChatScreen({super.key, required this.name, required this.avatarUrl});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  // 2. Création des contrôleurs et des données
  final ScrollController _scrollController = ScrollController();

  // On utilise les mêmes données factices
  static final List<Map<String, dynamic>> fakeMessages = [
    {'text': 'Hey, t\'es là ?', 'isMe': true, 'timestamp': DateTime.now().subtract(const Duration(days: 2, hours: 1))},
    {'text': 'Oui, salut !', 'isMe': false, 'timestamp': DateTime.now().subtract(const Duration(days: 2))},
    {'text': 'On se voit demain ?', 'isMe': true, 'timestamp': DateTime.now().subtract(const Duration(days: 1, hours: 5))},
    {'text': 'Carrément ! Vers quelle heure ?', 'isMe': false, 'timestamp': DateTime.now().subtract(const Duration(days: 1, hours: 4))},
    {'text': 'Alors, ça tient toujours pour aujourd\'hui ?', 'isMe': true, 'timestamp': DateTime.now().subtract(const Duration(hours: 2))},
    {'text': 'Oui, je suis prêt !', 'isMe': false, 'timestamp': DateTime.now().subtract(const Duration(hours: 1))},
    {'text': 'J\'arrive !', 'isMe': true, 'timestamp': DateTime.now()},
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Fonction pour construire le séparateur de date (légèrement améliorée)
  Widget _buildDateSeparator(BuildContext context, DateTime date) {
    // ... (la logique reste la même, mais on peut ajuster le style)
    final now = DateTime.now();
    final String label = DateUtils.isSameDay(date, now)
        ? 'AUJOURD\'HUI'
        : DateUtils.isSameDay(date, now.subtract(const Duration(days: 1)))
            ? 'HIER'
            : DateFormat('d MMMM y', 'fr_FR').format(date);
    
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12.0),
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF1F2C34)
              : const Color(0xFFE1F3FB),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            )
          ],
        ),
        child: Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    // On inverse la liste une seule fois
    final reversedMessages = fakeMessages.reversed.toList();

    return Scaffold(
      // On retire 'resizeToAvoidBottomInset: false', le comportement par défaut est maintenant le bon.
      appBar: AppBar(
        // ... votre AppBar existante avec widget.name et widget.avatarUrl ...
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.name, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500)),
            Text('en ligne', style: theme.textTheme.bodySmall),
          ],
        ),
        // ...
      ),
      body: GestureDetector(
        // 3. Permet de fermer le clavier en touchant la liste de messages
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(isDarkMode ? "assets/background_dark.png" : "assets/background_light.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              Expanded(
                // 4. Utilisation de ListView.separated pour la performance et la propreté
                child: ListView.separated(
                  controller: _scrollController,
                  reverse: true, // Toujours crucial pour un chat
                  padding: const EdgeInsets.all(8.0),
                  itemCount: reversedMessages.length,
                  itemBuilder: (context, index) {
                    final message = reversedMessages[index];
                    // La bulle de message est maintenant le seul item construit ici
                    return MessageBubble(
                      text: message['text'],
                      time: DateFormat.Hm().format(message['timestamp'] as DateTime),
                      isMe: message['isMe'],
                    );
                  },
                  separatorBuilder: (context, index) {
                    // Logique pour insérer un séparateur de date
                    bool showDateSeparator = false;
                    final message = reversedMessages[index];
                    
                    if (index == reversedMessages.length - 1) {
                      showDateSeparator = true; // Toujours pour le premier message
                    } else {
                      final previousMessage = reversedMessages[index + 1];
                      if (!DateUtils.isSameDay(
                          message['timestamp'] as DateTime, 
                          previousMessage['timestamp'] as DateTime)) {
                        showDateSeparator = true;
                      }
                    }

                    if (showDateSeparator) {
                      return _buildDateSeparator(context, message['timestamp'] as DateTime);
                    }
                    // Si pas de séparateur, on retourne un conteneur vide
                    return const SizedBox.shrink();
                  },
                ),
              ),
              const ChatInputBar(),
            ],
          ),
        ),
      ),
    );
  }
}