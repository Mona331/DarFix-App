import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'section_title.dart';

class PopularServices extends StatelessWidget {
  const PopularServices({super.key});

  static const Color pineGreen = Color(0xFF01796F);
  static const Color darkText = Color(0xFF263238);
  static const Color secondaryText = Color(0xFF899590);

  final List<Map<String, dynamic>> services = const [
    {
      'name': 'Plumbing Service',
      'provider': 'Ahmed Ali',
      'price': 'From \$15',
      'rating': '4.9',
      'icon': Icons.plumbing_rounded,
      'color': Color(0xFFE8F4F1),
    },
    {
      'name': 'Electrical Repair',
      'provider': 'Mohammed Saleh',
      'price': 'From \$20',
      'rating': '4.8',
      'icon': Icons.electrical_services_rounded,
      'color': Color(0xFFFFF5D9),
    },
    {
      'name': 'AC Maintenance',
      'provider': 'Omar Hassan',
      'price': 'From \$25',
      'rating': '4.9',
      'icon': Icons.ac_unit_rounded,
      'color': Color(0xFFEAF0FF),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Popular Services', actionText: 'See All'),

        const SizedBox(height: 15),

        SizedBox(
          height: 220,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: services.length,
            separatorBuilder: (context, index) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              final service = services[index];

              return Container(
                width: 175,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE9EFEC)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Service icon area
                    Container(
                      height: 105,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: service['color'],
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                      ),
                      child: Icon(service['icon'], size: 48, color: pineGreen),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(11),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service['name'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: darkText,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            service['provider'],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: secondaryText,
                            ),
                          ),

                          const SizedBox(height: 7),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                service['price'],
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: pineGreen,
                                ),
                              ),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Color(0xFFFFC107),
                                    size: 15,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    service['rating'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w500,
                                      color: darkText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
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
