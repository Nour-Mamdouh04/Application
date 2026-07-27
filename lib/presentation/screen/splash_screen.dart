import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/core/local_storage/base_local_storage.dart';
import 'package:velora/injection_container.dart';
import 'package:velora/app/rounting/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.forward();

   
    _navigateToNextScreen();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _navigateToNextScreen() async {
    
    await Future.delayed(const Duration(milliseconds: 2500));

    if (!mounted) return;

   
    final localStorage = getIt<BaseLocalStorage>();
    
    
    final isCompleted = await localStorage.getBool('isOnboardingOpen');

    if (isCompleted ?? false) {
   
      context.goNamed(Routes.login);
    } else {
      
      context.goNamed(Routes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            
              Image.asset(
                "lib/core/utils/assets/images/splash.jpeg", 
                width: 200,
                height: 200,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  
                  return const Icon(
                    Icons.shopping_bag_outlined,
                    size: 100,
                    color: Color.fromARGB(255, 187, 171, 148),
                  );
                },
              ),
              const SizedBox(height: 24),
             
              const Text(
                "VELORA",
                style: TextStyle(
                  fontSize: 36,
                  fontFamily: "DMSans",
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                  color: Color.fromARGB(255, 121, 113, 72),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}