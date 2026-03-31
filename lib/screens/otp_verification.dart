import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import 'new_password.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final auth = Get.find<AuthController>();
  late final String phone;
  final controller = TextEditingController();
  final focusNode = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    phone = Get.arguments as String;
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFF141414),
        body: Stack(
          children: [
            Positioned(
              top: 0, left: 0, right: 0,
              child: Image.asset(
                'assets/forget_password.png',
                fit: BoxFit.cover,
                height: 290,
              ),
            ),
            Positioned(
              top: 52, left: 16,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: const SizedBox(
                  width: 42, height: 42,
                  child: Image(image: AssetImage('assets/arrow.png')),
                ),
              ),
            ),
            Positioned(
              top: 117, left: 0, right: 0, bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text(
                      "OTP Verification",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: Color(0xFF23262F),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Please enter 6 digit code sent to your\n$phone Phone Number",
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color(0xFF777E90),
                      ),
                    ),
                    const SizedBox(height: 28),
                    GestureDetector(
                      onTap: () => focusNode.requestFocus(),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(6, (i) {
                          final isActive = controller.text.length == i;
                          final isFilled = controller.text.length > i;
                          return Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isActive ? const Color(0xFFFD4241) : const Color(0xFFDDDDDD),
                                width: 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isFilled ? controller.text[i] : '',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                                color: isActive ? const Color(0xFFFD4241) : const Color(0xFF23262F),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    TextField(
                      controller: controller,
                      focusNode: focusNode,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      onChanged: (_) => setState(() {}),
                      style: const TextStyle(color: Colors.transparent),
                      cursorColor: Colors.transparent,
                      decoration: const InputDecoration(counterText: '', border: InputBorder.none),
                    ),
                    const SizedBox(height: 15),
                    Center(
                      child: Obx(() {
                        return SizedBox(
                          width: 280,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: auth.isVerifying.value
                                ? null
                                : () => auth.verifyOtp(controller.text.trim()),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF141414),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: auth.isVerifying.value
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text(
                              "Verify",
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
                      const SizedBox(height: 24),
                      Center(
                        child: RichText(
                          text: const TextSpan(
                            text: "I don’t receive a code! ",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(0xFF777E90),
                            ),
                            children: [
                              TextSpan(
                                text: "Resend",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Color(0xFFFF1E00),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ));
  }
}
