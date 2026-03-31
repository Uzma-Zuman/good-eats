import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:good_eats/screens/privacy_policy.dart';
import 'package:good_eats/screens/setting.dart';

import 'contact us_dialog.dart';
import 'faqs.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Stack(
        children: [
          // White content container
          Positioned(
            top: 117,
            left: 0,
            right: 0,
            child: Container(
              width: 375,
              height: 695,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "How Can We Help ?",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                        height: 1.0,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SettingsButton(
                    title: 'Contact Us',
                    onTap: () {
                      showGeneralDialog(
                        context: context,
                        barrierDismissible: true,
                        barrierLabel: 'Dismiss',
                        barrierColor: Colors.black.withOpacity(0.3),
                        transitionDuration: const Duration(milliseconds: 200),
                        pageBuilder: (context, animation, secondaryAnimation) {
                          return BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                            child: ContactUsDialog(),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 16),
                  SettingsButton(
                    title: 'FAQ',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FaqsScreen()),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SettingsButton(
                    title: 'Terms of Service',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PrivacyPolicy()),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SettingsButton(
                    title: 'Privacy Policy',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PrivacyPolicy()),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Back arrow
          Positioned(
            top: 52,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SizedBox(
                width: 42,
                height: 42,
                child: Image.asset(
                  'assets/arrow.png',
                  width: 42,
                  height: 42,
                ),
              ),
            ),
          ),

          // Title
          Positioned(
            top: 58,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Support',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
