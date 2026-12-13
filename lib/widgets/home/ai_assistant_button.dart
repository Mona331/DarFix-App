import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AIAssistantButton extends StatelessWidget {
  const AIAssistantButton({super.key});

  static const Color pineGreen = Color(0xFF01796F);
  static const Color mustard = Color(0xFFFFDB58);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        // AI Assistant screen will be added later.
      },
      backgroundColor: pineGreen,
      elevation: 5,
      icon: const Icon(Icons.smart_toy_rounded, color: mustard, size: 22),
      label: Text(
        'AI Assistant',
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    );
  }
}
