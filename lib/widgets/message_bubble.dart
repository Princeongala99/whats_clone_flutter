import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final String time;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.text,
    required this.time,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final bubbleColor = isMe
        ? (isDarkMode ? WhatsAppColors.myMessageBubble : const Color(0xFFE7FFDB))
        : (isDarkMode ? WhatsAppColors.otherMessageBubble : Colors.white);
    
    final checkmarkColor = isDarkMode ? WhatsAppColors.blueLight : Colors.blue.shade400;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: isMe ? const Radius.circular(12) : const Radius.circular(0),
            bottomRight: isMe ? const Radius.circular(0) : const Radius.circular(12),
          ),
        ),
        color: bubbleColor,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 60, bottom: 5),
                child: Text(text, style: theme.textTheme.bodyLarge),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Row(
                  children: [
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                    if (isMe) ...[
                      const SizedBox(width: 5),
                      Icon(Icons.done_all, color: checkmarkColor, size: 16),
                    ],
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}