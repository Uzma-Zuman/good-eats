import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:good_eats/screens/privacy_policy.dart';
import 'package:good_eats/screens/support.dart';

import 'my profile.dart';
import 'notification_dialog.dart';


class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Stack(
        children: [
          // White container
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
                children: [
                  const SizedBox(height: 15),
                  SettingsButton(
                    title: 'Account Details',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => MyProfileScreen()),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SettingsButton(
                    title: 'Notifications',
                    onTap: () => showGeneralDialog(
                      barrierLabel: "Notification",
                      barrierDismissible: true,
                      barrierColor: Colors.transparent,
                      context: context,
                      transitionDuration: Duration(milliseconds: 200),
                      pageBuilder: (context, anim1, anim2) {
                        return Stack(
                          children: [
                            BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0), // Slightly more blur
                              child: Container(
                                color: Colors.black.withOpacity(0.02), // subtle dark overlay like in Figma
                              ),
                            ),

                            Align(
                              alignment: Alignment.bottomCenter,
                              child: NotificationDialog(),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  SettingsButton(
                    title: 'Support',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SupportScreen()),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SettingsButton(
                    title: 'About Us',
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
              child: Image.asset(
                'assets/arrow.png',
                width: 42,
                height: 42,
              ),
            ),
          ),

          // Settings title
          Positioned(
            top: 58,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'Settings',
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

class SettingsButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const SettingsButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white.withOpacity(0.5),
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  height: 1.0,
                  letterSpacing: -0.02,
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Image.asset(
                  'assets/menu-arrow.png',
                  width: 28.8,
                  height: 24.0,
                  opacity: const AlwaysStoppedAnimation(0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



