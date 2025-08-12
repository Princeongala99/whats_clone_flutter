import 'package:flutter/material.dart';
import 'package:whats_clone/utils/theme.dart';

class FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterPill({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // On détecte si le thème actuel est sombre ou clair
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // On définit les couleurs dynamiquement
    final Color backgroundColor;
    final Color textColor;

    if (isSelected) {
      // Si la pilule est sélectionnée
      backgroundColor = isDarkMode ? Colors.white : const Color.fromARGB(255, 252, 250, 249);
      textColor = isDarkMode ? WhatsAppColors.black : Colors.white;
    } else {
      // Si la pilule n'est pas sélectionnée
      backgroundColor = isDarkMode ? WhatsAppColors.otherMessageBubble : Colors.grey.shade200;
      textColor = isDarkMode ? Colors.white70 : Colors.black87;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          color: backgroundColor, // On utilise notre couleur dynamique
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: textColor, // On utilise notre couleur de texte dynamique
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}