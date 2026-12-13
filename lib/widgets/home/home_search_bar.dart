import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  static const Color pineGreen = Color(0xFF01796F);
  static const Color hintColor = Color(0xFF9AA5A1);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFFE9EFEC)),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for services...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12,
                    color: hintColor,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: pineGreen,
                    size: 23,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Filter Button
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: pineGreen,
              borderRadius: BorderRadius.circular(15),
            ),
            child: IconButton(
              onPressed: () {
                // We will add filter functionality later.
              },
              icon: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 23,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
