
import 'package:darfix1/screens/roleSelectionScreen.dart' show RoleSelectionScreen;
import 'package:darfix1/screens/signup.dart';
import 'package:darfix1/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController pageController = PageController();

  int currentPage = 0;

  final int totalPages = 3;

  void nextPage() {
    if (currentPage < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      goToRoleSelection();
    }
  }
  void skipToLastPage() {
    pageController.animateToPage(
      totalPages - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  // void goToSignUp() {
  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => SignUpScreen(),
  //     ),
  //   );
  // }
  void goToRoleSelection() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 20, top: 10),
                child: currentPage == totalPages - 1
                    ? const SizedBox(height: 40)
                    : TextButton(
                        onPressed: skipToLastPage,
                        child: Text(
                          'Skip',
                          style: GoogleFonts.lora(
                            fontSize: 16,
                            color: lightColorScheme.primary,
                          ),
                        ),
                      ),
              ),
            ),

            // Onboarding Pages
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: [
                  buildPage(
                    imgpath: 'assets/lottie/Home & Boiler Care.json',
                    title: 'Everything Your Home Needs',
                    description:
                        'From small fixes to major repairs, find the right professional for every job.',
                  ),

                 buildPage(
                    imgpath: 'assets/lottie/location.json',
                    title: 'Find Services Near You',
                    description:
                        'Discover trusted professionals around your location.',
                  ),
                   buildPage(
                    imgpath: 'assets/lottie/Booking confirmation.json',
                    title: 'Book with Confidence',
                    description:
                        'Choose your service and enjoy an easy booking experience.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Page Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(totalPages, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentPage == index ? 25 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentPage == index
                        ? lightColorScheme.primary
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Next / Get Started Button
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightColorScheme.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    currentPage == totalPages - 1
                        ? 'Get Started'
                        : 'Next',
                    style: GoogleFonts.lora(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Onboarding Page Widget
Widget buildPage({
  required String imgpath,
  required String title,
  required String description,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Lottie Animation
        Lottie.asset(
          imgpath,
          height: 300,
          width: 300,
          fit: BoxFit.contain,
          repeat: true,
          errorBuilder: (context, error, stackTrace) {
            return const SizedBox(
              height: 300,
              child: Center(
                child: Icon(
                  Icons.animation,
                  size: 70,
                  color: Colors.grey,
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 25),

        // Title
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.lora(
            fontSize: 25,
            color: lightColorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        // Description
        Text(
          description,
          textAlign: TextAlign.center,
          style: GoogleFonts.lora(
            fontSize: 16,
            color: Colors.grey.shade600,
            height: 1.6,
          ),
        ),
      ],
    ),
  );
}
