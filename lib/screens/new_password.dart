import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../widgets/custom_text_field.dart';

class CreateNewPasswordScreen extends StatelessWidget {
  CreateNewPasswordScreen({super.key});

  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      body: SizedBox.expand(
        child: Stack(
          children: [
            // Background Image
            SizedBox(
              width: screenWidth,
              height: 290,
              child: Image.asset(
                'assets/forget_password.png',
                fit: BoxFit.cover,
              ),
            ),

            // Back Arrow
            Positioned(
              top: 52,
              left: 16,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Image(
                    image: AssetImage('assets/arrow.png'),
                  ),
                ),
              ),
            ),

            // White Container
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
                        "Create New Password",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: Color(0xFF23262F),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Your new password must be different\nfrom the previous password you used",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          color: Color(0xFF777E90),
                        ),
                      ),
                      const SizedBox(height: 32),
                      const TextFieldLabel("New Password"),
                      const SizedBox(height: 2),
                      CustomTextField(
                        controller: _newPasswordController,
                        isPassword: true,
                        hintImage: 'assets/password.png',
                      ),
                      const SizedBox(height: 24),
                      const TextFieldLabel("Confirm New Password"),
                      const SizedBox(height: 2),
                      CustomTextField(
                        controller: _confirmPasswordController,
                        isPassword: true,
                        hintImage: 'assets/password.png',
                      ),
                      const SizedBox(height: 35),
                      Center(
                        child: SizedBox(
                          width: 280,
                          height: 54,
                          child: Obx(() {
                            final loading = _authController.isVerifying.value;
                            return ElevatedButton(
                              onPressed: loading
                                  ? null
                                  : () => _authController.updatePassword(
                                _newPasswordController.text.trim(),
                                _confirmPasswordController.text.trim(),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF141414),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: loading
                                  ? const CircularProgressIndicator(color: Colors.white)
                                  : const Text(
                                "Save & Update",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }),
                        ),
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
