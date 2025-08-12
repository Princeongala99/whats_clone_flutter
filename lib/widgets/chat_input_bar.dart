import 'package:flutter/material.dart';

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _textController = TextEditingController();
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      // Met à jour l'état uniquement si nécessaire pour changer l'icône
      if (_textController.text.isNotEmpty != _isTyping) {
        setState(() {
          _isTyping = _textController.text.isNotEmpty;
        });
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      color: theme.scaffoldBackgroundColor,
      child: Row(
        children: [
          Expanded(
            child: Card(
              color: isDarkMode ? const Color(0xFF202C33) : Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              child: TextFormField(
                controller: _textController,
                style: TextStyle(color: theme.textTheme.bodyLarge?.color),
                decoration: InputDecoration(
                  // On remet une icône emoji simple et non cliquable
                  prefixIcon: Icon(Icons.emoji_emotions_outlined, color: Colors.grey.shade500),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.attach_file, color: Colors.grey.shade500),
                      const SizedBox(width: 10),
                      Icon(Icons.camera_alt, color: Colors.grey.shade500),
                      const SizedBox(width: 10),
                    ],
                  ),
                  hintText: 'Message',
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          FloatingActionButton(
            onPressed: () { /* TODO: Logique d'envoi de message */ },
            backgroundColor: theme.colorScheme.primary,
            elevation: 1,
            // L'icône change toujours en fonction de l'état _isTyping
            child: Icon(_isTyping ? Icons.send : Icons.mic, color: Colors.white),
          ),
        ],
      ),
    );
  }
}