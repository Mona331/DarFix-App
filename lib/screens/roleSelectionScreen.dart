import 'package:darfix1/screens/signin_temp.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:darfix1/theme/theme.dart';
//import 'package:darfix1/screens/signin.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String? selectedRole;

  void continueToNextScreen() {
    if (selectedRole == null) return;

    if (selectedRole == 'Customer') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignInScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Provider registration will be available soon.'),
        ),
      );
    }
  }

  Widget roleCard({
    required String title,
    required String description,
    required IconData icon,
    required String role,
  }) {
    final bool isSelected = selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: isSelected
              ? lightColorScheme.primary.withOpacity(0.07)
              : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? lightColorScheme.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: BoxDecoration(
                color: isSelected
                    ? lightColorScheme.primary
                    : const Color(0xFFFFDB58).withOpacity(0.25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                icon,
                size: 32,
                color: isSelected ? Colors.white : lightColorScheme.primary,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.lora(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: lightColorScheme.primary,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    description,
                    style: GoogleFonts.lora(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected
                  ? lightColorScheme.primary
                  : Colors.grey.shade400,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Back Button
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: lightColorScheme.primary,
                ),
              ),

              const SizedBox(height: 35),

              // Heading
              Text(
                'Welcome to DarFix!',
                style: GoogleFonts.lora(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: lightColorScheme.primary,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'How would you like to use DarFix?',
                style: GoogleFonts.lora(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 45),

              // Customer Card
              roleCard(
                title: "I'm a Customer",
                description:
                    'Find trusted professionals and book home services easily.',
                icon: Icons.home_repair_service_outlined,
                role: 'Customer',
              ),

              const SizedBox(height: 22),

              // Provider Card
              roleCard(
                title: "I'm a Provider",
                description:
                    'Offer your services and receive requests from customers.',
                icon: Icons.handyman_outlined,
                role: 'Provider',
              ),

              const Spacer(),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: selectedRole == null ? null : continueToNextScreen,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightColorScheme.primary,
                    disabledBackgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: Text(
                    'Continue',
                    style: GoogleFonts.lora(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
