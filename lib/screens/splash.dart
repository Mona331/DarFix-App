import 'package:darfix1/screens/onboardingScreen.dart';
//import 'package:darfix1/screens/signin.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> hammerRotation;
  late Animation<double> nailMovement;
  late Animation<double> screwdriverRotation;
  late Animation<double> houseAnimation;
  late Animation<double> windowsAnimation;
  late Animation<double> hammerAnimation;
  late Animation<double> nailAnimation;
  late Animation<double> screwdriverAnimation;
  late Animation<double> swooshAnimation;
  late Animation<double> textAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );

    houseAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
    );

    windowsAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.15, 0.35, curve: Curves.easeOut),
    );

    hammerAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.30, 0.50, curve: Curves.easeOutBack),
    );

    nailAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.45, 0.65, curve: Curves.bounceOut),
    );

    screwdriverAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.60, 0.78, curve: Curves.easeOutBack),
    );

    swooshAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.70, 0.90, curve: Curves.easeInOut),
    );

    textAnimation = CurvedAnimation(
      parent: controller,
      curve: const Interval(0.85, 1.0, curve: Curves.easeOut),
    );

    // Hammer movement
    hammerRotation =
        TweenSequence<double>([
          // رفع المطرقة للخلف
          TweenSequenceItem(
            tween: Tween(
              begin: 0.0,
              end: -0.30,
            ).chain(CurveTween(curve: Curves.easeOut)),
            weight: 25,
          ),

          // ضربة سريعة للأسفل
          TweenSequenceItem(
            tween: Tween(
              begin: -0.30,
              end: 0.15,
            ).chain(CurveTween(curve: Curves.easeIn)),
            weight: 15,
          ),

          // ارتداد المطرقة
          TweenSequenceItem(tween: Tween(begin: 0.15, end: 0.06), weight: 15),

          // العودة إلى الوضع الأصلي
          TweenSequenceItem(
            tween: Tween(
              begin: 0.06,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeOut)),
            weight: 45,
          ),
        ]).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.50, 0.78),
          ),
        );
    // Nail movement
    nailMovement =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: 12.0), weight: 50),
          TweenSequenceItem(
            tween: Tween(
              begin: 12.0,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeOut)),
            weight: 50,
          ),
        ]).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.48, 0.75),
          ),
        );

    // Screwdriver movement
    screwdriverRotation =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.25), weight: 40),
          TweenSequenceItem(tween: Tween(begin: 0.25, end: -0.12), weight: 30),
          TweenSequenceItem(tween: Tween(begin: -0.12, end: 0.0), weight: 30),
        ]).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.60, 0.85),
          ),
        );
    controller.forward();
    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  Widget logoPart(String name, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: Image.asset(
        'assets/animations/$name.png',
        fit: BoxFit.contain,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            fit: StackFit.expand,
            children: [
              logoPart('house', houseAnimation),
              logoPart('windows', windowsAnimation),
              RotationTransition(
                turns: AlwaysStoppedAnimation(
                  hammerRotation.value / (2 * 3.1415926535),
                ),
                alignment: const Alignment(-0.35, -0.20),
                child: logoPart('hammer', hammerAnimation),
              ),
              AnimatedBuilder(
                animation: nailMovement,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, nailMovement.value),
                    child: child,
                  );
                },
                child: logoPart('nail', nailAnimation),
              ),
              AnimatedBuilder(
                animation: screwdriverRotation,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: screwdriverRotation.value,
                    alignment: const Alignment(0.0, -0.1),
                    child: child,
                  );
                },
                child: logoPart('screwdriver', screwdriverAnimation),
              ),
              logoPart('swoosh', swooshAnimation),
              logoPart('darfix_text', textAnimation),
              logoPart('tagline', textAnimation),
            ],
          ),
        ),
      ),
    );
  }
}
