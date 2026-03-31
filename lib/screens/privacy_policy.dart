import 'package:flutter/material.dart';

class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            const Text(
              "Lorem ipsum",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                height: 1.25,
                letterSpacing: -0.01,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),


            Text(
              "dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis molestie nisi sit sed. "
                  "Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque magna. "
                  "Varius nisl aliquet mauris tempor amet in. dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis "
                  "molestie nisi sit sed. Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque "
                  "magna. Varius nisl aliquet mauris tempor amet in.",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 20 / 14,
                letterSpacing: -0.01,
                color: Colors.black.withOpacity(0.6),
                textBaseline: TextBaseline.alphabetic,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 14),

            /// **Title 2**
            const Text(
              "Lorem ipsum",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 16,
                height: 1.25,
                letterSpacing: -0.01,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),


            Text(
              "dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis molestie nisi sit sed. "
                  "Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque magna. "
                  "Varius nisl aliquet mauris tempor amet in. dolor sit amet consectetur. Quam bibendum sit nec egestas facilisis "
                  "molestie nisi sit sed. Lobortis neque neque amet facilisis sapien velit sed id suspendisse. Sed ac porta pellentesque "
                  "magna. Varius nisl aliquet mauris tempor amet in.",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                height: 20 / 14, // Line height conversion
                letterSpacing: -0.01,
                color: Colors.black.withOpacity(0.6),
                textBaseline: TextBaseline.alphabetic,
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    ),
    ),Positioned(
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
            'Privacy Policy',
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
