import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../widgets/phone_number.dart';
import 'otp_verification.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final authC = Get.find<AuthController>();
  bool _isLoading = false;

  void _sendCode() async {
    final raw = authC.phone.text.trim();
    await authC.sendCode(raw);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SizedBox.expand(
        child: Stack(
          children: [
            SizedBox(
              width: screenWidth,
              height: 290,
              child: Image.asset(
                'assets/forget_password.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 52,
              left: 16,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Image(image: AssetImage('assets/arrow.png')),
                ),
              ),
            ),
            Positioned(
              top: 117,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                width: screenWidth,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: Color(0xFF23262F),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "Enter the Registered Mobile Number",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                          color: Color(0xFF777E90),
                        ),
                      ),
                      const SizedBox(height: 28),
                      PhoneNumberField(controller: authC.phone),
                      const SizedBox(height: 40),
                      Center(
                        child: Obx(() {
                          final sending = authC.isSendingCode.value;
                          return SizedBox(
                            width: 280,
                            height: 54,
                            child: ElevatedButton(
                              onPressed: sending ? null : _sendCode,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF141414),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: sending
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : const Text(
                                "Send Code",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
