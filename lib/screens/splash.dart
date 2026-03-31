import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.horizontal,
        children: [
          // Page 1: White background with centered logo
          const Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Image(
                image: AssetImage('assets/splash-logo.png'),
                width: 287,
                height: 92,
              ),
            ),
          ),

          // Page 2: Full image splash screen
          Scaffold(
            body: SizedBox.expand(
              child: Image.asset(
                'assets/Splash Screen.png',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Page 3: Login screen
          const LoginScreen(),
        ],
      ),
    );
  }
}
