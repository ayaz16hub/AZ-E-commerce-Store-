import 'package:flutter/material.dart';

import '../../../core/services/local_storage_service.dart';
import '../../buyer/presentation/home/buyer_home_screen.dart';
import '../../onboarding/presentation/onboarding_screen.dart';
import '../../authentication/presentation/login/login_screen.dart';
import '../../seller/seller_home_screen.dart';
import '../services/splash_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    checkUser();


    _controller = AnimationController(
      vsync: this,
      duration:  Duration(milliseconds: 1500),
    );

    _scaleAnimation = Tween(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _fadeAnimation = Tween(begin: 0.0, end: 1.0).animate(_controller);

    _controller.forward();

    _navigate();
  }

  Future<void> _navigate() async {

    await Future.delayed(Duration(seconds: 3));

    bool seen = await LocalStorageService.hasSeenOnBoarding();

    if (!mounted) return;

    // Onboarding first
    if (!seen) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => OnboardingScreen(),
        ),
      );

      return;
    }

    // User Role Check
    String? role = await SplashService().getUserRole();

    if (!mounted) return;

    if (role == null) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(),
        ),
      );

    } else if (role == "buyer") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BuyerHomeScreen(),
        ),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SellerDashboardScreen(),
        ),
      );

    }

  }


  Future<void> checkUser() async {

    await Future.delayed(Duration(seconds: 2));

    String? role = await SplashService().getUserRole();

    if (!mounted) return;

    if (role == null) {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => LoginScreen(),
        ),
      );

    } else if (role == "buyer") {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BuyerHomeScreen(),
        ),
      );

    } else {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SellerDashboardScreen(),
        ),
      );

    }

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,

          child: ScaleTransition(
            scale: _scaleAnimation,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

               Image.asset("Assets/images/app_Logo.png"),

                 SizedBox(height: 25),

                 Text(
                  "ShopEase",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                 SizedBox(height: 8),

                Text(
                  "Your Online Marketplace",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),

                 SizedBox(height: 45),

                 CircularProgressIndicator(
                  color: Color(0xff22C55E),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}