import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'section_title.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  static const Color pineGreen = Color(0xFF01796F);
  static const Color lightGreen = Color(0xFFE8F4F1);
  static const Color darkText = Color(0xFF263238);

  final List<Map<String, dynamic>> categories = const [
    {
      'name': 'Plumbing',
      'icon': Icons.plumbing_rounded,
      'color': Color(0xFFE8F4F1),
    },
    {
      'name': 'Electrical',
      'icon': Icons.electrical_services_rounded,
      'color': Color(0xFFFFF5D9),
    },
    {
      'name': 'Cleaning',
      'icon': Icons.cleaning_services_rounded,
      'color': Color(0xFFEAF0FF),
    },
    {
      'name': 'AC Repair',
      'icon': Icons.ac_unit_rounded,
      'color': Color(0xFFFFEDE9),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Categories', actionText: 'See All'),

        const SizedBox(height: 16),

        SizedBox(
          height: 112,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final category = categories[index];

              return GestureDetector(
                onTap: () {
                  // Category navigation will be added later.
                },
                child: SizedBox(
                  width: 76,
                  child: Column(
                    children: [
                      Container(
                        width: 65,
                        height: 65,
                        decoration: BoxDecoration(
                          color: category['color'],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Icon(
                          category['icon'],
                          color: pineGreen,
                          size: 29,
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        category['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: darkText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 25),
      ],
    );
  }
}
