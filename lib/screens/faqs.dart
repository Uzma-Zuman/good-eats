import 'package:flutter/material.dart';
import 'package:good_eats/screens/setting.dart';


class FaqsScreen extends StatelessWidget {
  const FaqsScreen({super.key});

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
                    title: 'Question Placholder',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),
                  SettingsButton(
                    title: 'Question Placholder',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),
                  SettingsButton(
                    title: 'Question Placholder',
                    onTap: () {},
                  ),
                  const SizedBox(height: 14),
                  SettingsButton(
                    title: 'Question Placholder',
                    onTap: () {},
                  ),const SizedBox(height: 14),
                  SettingsButton(
                    title: 'Question Placholder',
                    onTap: () {},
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
            top: 43,
            left: 27,
            right: 0,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Frequently Asked',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Questions',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
