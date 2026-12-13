import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final TextEditingController searchController;
  final Function(String) onMessage;

  const HomeHeader({
    super.key,
    required this.searchController,
    required this.onMessage,
  });

  static const Color pineGreen = Color(0xFF01796F);
  static const Color mustard = Color(0xFFFFDB58);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 25),
      decoration: const BoxDecoration(
        color: pineGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),

      child: Column(
        children: [

          // Location and Notifications
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Location',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: mustard,
                        size: 20,
                      ),

                      SizedBox(width: 5),

                      Text(
                        'Aden, Yemen',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      SizedBox(width: 5),

                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: IconButton(
                  onPressed: () {
                    onMessage('No new notifications');
                  },

                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: Colors.white,
                    size: 25,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Search Bar
          Row(
            children: [

              Expanded(
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: TextField(
                    controller: searchController,

                    decoration: InputDecoration(
                      hintText: 'Search for services...',

                      hintStyle: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14,
                      ),

                      prefixIcon: const Icon(
                        Icons.search,
                        color: pineGreen,
                      ),

                      border: InputBorder.none,

                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Container(
                height: 50,
                width: 50,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: IconButton(
                  onPressed: () {
                    onMessage('Filters coming soon!');
                  },

                  icon: const Icon(
                    Icons.tune_rounded,
                    color: pineGreen,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}