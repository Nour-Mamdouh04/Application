import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:velora/core/local_storage/base_local_storage.dart';
import 'package:velora/injection_container.dart';
import 'package:velora/app/rounting/routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const Color brandGold = Color.fromARGB(255, 161, 146, 72);

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Welcome to Velora",
      "description":
          "Discover the fragrance that feels like you. Explore our luxury collection of custom scents.",
      "icon": Icons.shopping_bag_outlined,
    },
    {
      "title": "Clean & Curated",
      "description":
          "Every accessory and fragrance is selected with strict standards for absolute premium quality.",
      "icon": Icons.verified_outlined,
    },
    {
      "title": "Fast & Secure Delivery",
      "description":
          "Order with confidence. Experience safe payments, fast shipping, and direct tracking.",
      "icon": Icons.local_shipping_outlined,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final localStorage = getIt<BaseLocalStorage>();
    await localStorage.setBool('isOnboardingOpen', true);

    if (mounted) {
      context.pushReplacementNamed(Routes.signUp);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(
                  255,
                  105,
                  93,
                  32,
                ).withValues(alpha: isDark ? 0.03 : 0.05),
              ),
            ),
          ),

          Positioned(
            bottom: -150,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(
                  255,
                  105,
                  93,
                  32,
                ).withValues(alpha: isDark ? 0.03 : 0.05),
              ),
            ),
          ),

          PageView.builder(
            controller: _pageController,
            onPageChanged: (int index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: _onboardingData.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        color: brandGold.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _onboardingData[index]["icon"] as IconData,
                        size: 90,
                        color: brandGold,
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      _onboardingData[index]["title"]!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily: "DMSans",
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      _onboardingData[index]["description"]!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: "DMSans",
                        color: isDark
                            ? Colors.grey.shade400
                            : Colors.grey.shade600,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 100),
                  ],
                ),
              );
            },
          ),

          if (_currentPage < _onboardingData.length - 1)
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: _completeOnboarding,
                child: Text(
                  "Skip",
                  style: TextStyle(
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade700,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: "DMSans",
                  ),
                ),
              ),
            ),

          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _currentPage > 0
                    ? ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandGold,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 1,
                        ),
                        onPressed: () {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Text(
                          "Back",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: "DMSans",
                          ),
                        ),
                      )
                    : SizedBox(width: 85),

                Row(
                  children: List.generate(
                    _onboardingData.length,
                    (index) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: _currentPage == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? brandGold
                            : (isDark
                                  ? Colors.grey.shade800
                                  : Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brandGold,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 1,
                  ),
                  onPressed: () {
                    if (_currentPage < _onboardingData.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      _completeOnboarding();
                    }
                  },
                  child: Text(
                    _currentPage == _onboardingData.length - 1
                        ? "Get Started"
                        : "Next",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: "DMSans",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
