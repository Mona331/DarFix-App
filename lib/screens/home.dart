import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Brand Colors
  static const Color pineGreen = Color(0xFF01796F);
  static const Color mustard = Color(0xFFFFDB58);
  static const Color backgroundColor = Color(0xFFF8FAF9);

  int selectedIndex = 0;

  final TextEditingController searchController = TextEditingController();

  // Categories
  final List<Map<String, dynamic>> categories = [
    {'name': 'Cleaning', 'icon': Icons.cleaning_services_outlined},
    {'name': 'Repairing', 'icon': Icons.handyman_outlined},
    {'name': 'Plumbing', 'icon': Icons.plumbing_outlined},
    {'name': 'Electrical', 'icon': Icons.electrical_services_outlined},
    {'name': 'AC Services', 'icon': Icons.ac_unit},
    {'name': 'Moving', 'icon': Icons.local_shipping_outlined},
  ];

  // Popular Services
  final List<Map<String, dynamic>> popularServices = [
    {
      'name': 'Home Cleaning',
      'rating': '4.8',
      'category': 'Cleaning',
      'price': 'From \$25',
      //'icon': Icons.cleaning_services,
      'image':'assets/images/cleaning.jpg',
      'color': Color(0xFFE1F1ED),
    },
    {
      'name': 'Plumbing Repair',
      'rating': '4.9',
      'category': 'Plumbing',
      'price': 'From \$30',
      //'icon': Icons.plumbing,
      'image': 'assets/images/plumbing.jpg',
      'color': Color(0xFFFFF1D0),
    },
    {
      'name': 'Electrical Repair',
      'rating': '4.7',
      'category': 'Electrical',
      'price': 'From \$20',
      //'icon': Icons.electrical_services,
      'image': 'assets/images/electrical.jpg',
      'color': Color(0xFFE8EDFF),
    },
  ];

  // Nearby Providers
  final List<Map<String, dynamic>> nearbyProviders = [
    {
      'name': 'Ahmed Mohammed',
      'service': 'Plumbing Specialist',
      'rating': '4.9',
      'distance': '1.2 km away',
     // 'icon': Icons.person,
     'image': 'assets/images/man1.jpg',
    },
    {
      'name': 'Ali Hassan',
      'service': 'Electrical Technician',
      'rating': '4.8',
      'distance': '2.5 km away',
      //'icon': Icons.person,
       'image': 'assets/images/man2.jpg',
    },
    {
      'name': 'Omar Saleh',
      'service': 'Home Cleaning',
      'rating': '4.7',
      'distance': '3.0 km away',
      //'icon': Icons.person,
       'image': 'assets/images/man3.jpg',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Show temporary message
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: pineGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // AI Assistant Bottom Sheet
  void openAIAssistant() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.65,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),

              Container(
                width: 45,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 25),

              CircleAvatar(
                radius: 32,
                backgroundColor: pineGreen.withOpacity(0.1),
                child: const Icon(
                  Icons.smart_toy_outlined,
                  size: 35,
                  color: pineGreen,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'DarFix AI Assistant',
                style: GoogleFonts.lora(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: pineGreen,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'How can I help you today?',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),

              const Spacer(),

              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Describe your home problem...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        showMessage('AI Assistant will be connected soon!');
                      },
                      icon: const Icon(Icons.send_rounded, color: pineGreen),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(child: buildHeader()),

            // Offers
            SliverToBoxAdapter(child: buildOffers()),

            // Categories
            SliverToBoxAdapter(child: buildCategories()),

            // Popular Services
            SliverToBoxAdapter(child: buildPopularServices()),

            // Nearby Providers
            SliverToBoxAdapter(child: buildNearbyServices()),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),

      // AI Assistant Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openAIAssistant,
        backgroundColor: mustard,
        foregroundColor: pineGreen,
        elevation: 4,
        icon: const Icon(Icons.smart_toy_outlined),
        label: Text(
          'AI Assistant',
          style: GoogleFonts.lora(fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      // Bottom Navigation
      bottomNavigationBar: buildBottomNavigation(),
    );
  }

  // =========================================
  // HEADER
  // =========================================

  Widget buildHeader() {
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
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(Icons.location_on, color: mustard, size: 20),

                      const SizedBox(width: 5),

                      const Text(
                        'Aden, Yemen',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(width: 5),

                      const Icon(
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
                    showMessage('No new notifications');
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

                      prefixIcon: const Icon(Icons.search, color: pineGreen),

                      border: InputBorder.none,

                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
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
                    showMessage('Filters coming soon!');
                  },

                  icon: const Icon(Icons.tune_rounded, color: pineGreen),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================
  // SPECIAL OFFERS
  // =========================================

  Widget buildOffers() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 25),

      child: Column(
        children: [
          sectionTitle(
            'Special For You',
            'See All',
            () => showMessage('All offers coming soon'),
          ),

          const SizedBox(height: 15),

          Container(
            height: 192,
            width: double.infinity,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),

              gradient: const LinearGradient(
                colors: [
                  Color(0xFF005D55),
                  Color(0xFF01796F),
                  Color(0xFF48A99A),
                ],

                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),

            child: Stack(
              children: [
                Positioned(
                  right: -25,
                  bottom: -30,
                  child: Icon(
                    Icons.home_repair_service,
                    size: 180,
                    color: Colors.white.withOpacity(0.10),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),

                        decoration: BoxDecoration(
                          color: mustard,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: const Text(
                          'SPECIAL OFFER',
                          style: TextStyle(
                            color: pineGreen,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Make Your Home\nFeel Like New!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Discover our professional home services.',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),

                      const Spacer(),
                    //SizedBox(height: 5,),
                      SizedBox(
                        height: 30,

                        child: ElevatedButton(
                          onPressed: () {
                            showMessage('Offers coming soon!');
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: mustard,
                            foregroundColor: pineGreen,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                          ),

                          child: const Text(
                            'Explore Now',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // CATEGORIES
  // =========================================

  Widget buildCategories() {
    return Padding(
      padding: const EdgeInsets.only(top: 28),

      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: sectionTitle(
              'Categories',
              'See All',
              () => showMessage('All categories coming soon'),
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            height: 105,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 15),

              itemCount: categories.length,

              itemBuilder: (context, index) {
                final category = categories[index];

                return GestureDetector(
                  onTap: () {
                    showMessage('${category['name']} selected');
                  },

                  child: SizedBox(
                    width: 85,

                    child: Column(
                      children: [
                        Container(
                          height: 58,
                          width: 58,

                          decoration: BoxDecoration(
                            color: pineGreen.withOpacity(0.08),
                            shape: BoxShape.circle,
                          ),

                          child: Icon(
                            category['icon'],
                            color: pineGreen,
                            size: 27,
                          ),
                        ),

                        const SizedBox(height: 9),

                        Text(
                          category['name'],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,

                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // POPULAR SERVICES
  // =========================================

  Widget buildPopularServices() {
    return Padding(
      padding: const EdgeInsets.only(top: 15, left: 20, right: 20),

      child: Column(
        children: [
          sectionTitle(
            'Popular Services',
            'See All',
            () => showMessage('All popular services coming soon'),
          ),

          const SizedBox(height: 16),

          SizedBox(
            height: 190,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,

              itemCount: popularServices.length,

              itemBuilder: (context, index) {
                final service = popularServices[index];

                return Container(
                  width: 165,

                  margin: const EdgeInsets.only(right: 14),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Service Image Placeholder
                      Expanded(
                        child: Container(
                          width: double.infinity,
                           clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: service['color'],
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                          ),

                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: Image.asset(
                                  service['image'],
                                  fit: BoxFit.cover,
                                ),
                              ),

                              Positioned(
                                top: 10,
                                left: 10,

                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 4,
                                  ),

                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(7),
                                  ),

                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: mustard,
                                        size: 13,
                                      ),

                                      const SizedBox(width: 3),

                                      Text(
                                        service['rating'],
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              Positioned(
                                top: 5,
                                right: 5,

                                child: IconButton(
                                  onPressed: () {
                                    showMessage('Added to favorites');
                                  },

                                  icon: const Icon(
                                    Icons.favorite_border,
                                    color: mustard,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(10),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service['name'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,

                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              service['price'],
                              style: const TextStyle(
                                fontSize: 11,
                                color: pineGreen,
                                fontWeight: FontWeight.w600,
                              ),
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
        ],
      ),
    );
  }

  // =========================================
  // NEARBY SERVICES
  // =========================================

  Widget buildNearbyServices() {
    return Padding(
      padding: const EdgeInsets.only(top: 28, left: 20, right: 20),

      child: Column(
        children: [
          sectionTitle(
            'Nearby Services',
            'See All',
            () => showMessage('Nearby providers coming soon'),
          ),

          const SizedBox(height: 15),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),

            itemCount: nearbyProviders.length,

            itemBuilder: (context, index) {
              final provider = nearbyProviders[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),

                padding: const EdgeInsets.all(13),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.035),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    // Provider Avatar
                    // Provider Image
                    Container(
                      height: 60,
                      width: 60,
                      clipBehavior: Clip.antiAlias,

                      decoration: BoxDecoration(
                        color: pineGreen.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(13),
                      ),

                      child: Image.asset(
                        provider['image'],
                        fit: BoxFit.cover,
                        cacheWidth: 120,

                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            color: pineGreen,
                            size: 35,
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 13),

                    // Provider Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            provider['name'],

                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            provider['service'],

                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),

                          const SizedBox(height: 7),

                          Row(
                            children: [
                              const Icon(Icons.star, color: mustard, size: 15),

                              const SizedBox(width: 3),

                              Text(
                                provider['rating'],
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Icon(
                                Icons.location_on_outlined,
                                color: Colors.grey.shade500,
                                size: 14,
                              ),

                              const SizedBox(width: 3),

                              Text(
                                provider['distance'],
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // View Button
                    IconButton(
                      onPressed: () {
                        showMessage('Provider details coming soon!');
                      },

                      icon: const Icon(
                        Icons.arrow_forward_ios,
                        color: pineGreen,
                        size: 17,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================
  // SECTION TITLE
  // =========================================

  Widget sectionTitle(String title, String action, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,

          style: GoogleFonts.lora(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        GestureDetector(
          onTap: onTap,

          child: Text(
            action,

            style: const TextStyle(
              color: pineGreen,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // =========================================
  // BOTTOM NAVIGATION
  // =========================================

  Widget buildBottomNavigation() {
    final List<Map<String, dynamic>> navItems = [
      {
        'icon': Icons.home_outlined,
        'activeIcon': Icons.home_rounded,
        'label': 'Home',
      },
      {
        'icon': Icons.explore_outlined,
        'activeIcon': Icons.explore,
        'label': 'Explore',
      },
      {
        'icon': Icons.calendar_month_outlined,
        'activeIcon': Icons.calendar_month,
        'label': 'Bookings',
      },
      // {
      //   'icon': Icons.chat_bubble_outline,
      //   'activeIcon': Icons.chat_bubble,
      //   'label': 'Chat',
      // },
      {
        'icon': Icons.person_outline,
        'activeIcon': Icons.person,
        'label': 'Profile',
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),

      child: SafeArea(
        top: false,

        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,

            children: List.generate(navItems.length, (index) {
              final bool isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });

                  if (index != 0) {
                    showMessage(
                      '${navItems[index]['label']} page coming soon!',
                    );
                  }
                },

                child: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [
                    Icon(
                      isSelected
                          ? navItems[index]['activeIcon']
                          : navItems[index]['icon'],

                      color: isSelected ? pineGreen : Colors.grey.shade500,

                      size: 23,
                    ),

                    const SizedBox(height: 5),

                    Text(
                      navItems[index]['label'],

                      style: TextStyle(
                        fontSize: 10,

                        color: isSelected ? pineGreen : Colors.grey.shade500,

                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
