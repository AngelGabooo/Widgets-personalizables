import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';

// MOLÉCULA: Combina átomos (Icon, CustomText) en un botón
class ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color buttonColor;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.buttonColor = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon), // Átomo de Flutter
          const SizedBox(width: 8),
          // Usando nuestro átomo personalizado
          CustomText(
            text: label,
            color: Colors.white,
            isBold: true,
          ),
        ],
      ),
    );
  }
}