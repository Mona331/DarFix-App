import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'section_title.dart';

class NearbyServices extends StatelessWidget {
  const NearbyServices({super.key});

  static const Color pineGreen = Color(0xFF01796F);
  static const Color darkText = Color(0xFF263238);
  static const Color secondaryText = Color(0xFF899590);

  final List<Map<String, dynamic>> providers = const [
    {
      'name': 'Ahmed Ali',
      'service': 'Professional Plumber',
      'rating': '4.9',
      'distance': '1.2 km away',
      'initials': 'AA',
    },
    {
      'name': 'Mohammed Saleh',
      'service': 'Electrician',
      'rating': '4.8',
      'distance': '2.5 km away',
      'initials': 'MS',
    },
    {
      'name': 'Omar Hassan',
      'service': 'AC Technician',
      'rating': '4.9',
      'distance': '3.0 km away',
      'initials': 'OH',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Nearby Services', actionText: 'See All'),

        const SizedBox(height: 15),

        ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: providers.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final provider = providers[index];

            return Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: const Color(0xFFE9EFEC)),
              ),
              child: Row(
                children: [
                  // Provider avatar
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F4F1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        provider['initials'],
                        style: GoogleFonts.poppins(
                          color: pineGreen,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Provider information
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          provider['name'],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: darkText,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          provider['service'],
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: secondaryText,
                          ),
                        ),

                        const SizedBox(height: 7),

                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFFFC107),
                              size: 15,
                            ),

                            const SizedBox(width: 3),

                            Text(
                              provider['rating'],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(width: 10),

                            const Icon(
                              Icons.location_on_outlined,
                              color: secondaryText,
                              size: 14,
                            ),

                            const SizedBox(width: 2),

                            Text(
                              provider['distance'],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Availability indicator
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Available',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            color: const Color(0xFF388E3C),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 14,
                        color: secondaryText,
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 25),
      ],
    );
  }
}
