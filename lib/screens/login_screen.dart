import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_eats/screens/signup_screen.dart';
import '../controller/auth_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/toggle_button.dart';
import 'forget_passwrd.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.put(AuthController());

    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Column(
        children: [
          const SizedBox(height: 55),
          Image.asset('assets/login_logo.png', width: 118, height: 103.31),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(() => ToggleSwitch(
                      options: ['Restaurant', 'Customer'],
                      selectedOption: auth.isRestaurant.value ? 'Restaurant' : 'Customer',
                      onToggle: auth.toggleRole,
                      unselectedColor: Colors.transparent,
                    )),
                    const SizedBox(height: 20),
                    const Text(
                      'Welcome Sign in',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Login to continue using our platform',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: Color(0xFF777E90),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text('Email Address',
                        style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400, fontSize: 14, color: Color(0xFF777E90))),
                    const SizedBox(height: 2),
                    CustomTextField(controller: auth.loginEmail, hintText: 'joannecooper@gmail.com'),
                    const SizedBox(height: 24),
                    const Text('Password',
                        style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400, fontSize: 14, color: Color(0xFF777E90))),
                    const SizedBox(height: 2),
                    CustomTextField(controller: auth.loginPassword, isPassword: true, hintImage: 'assets/password.png'),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => Get.to(() => const ForgotPasswordScreen()),
                      child: const Align(
                        alignment: Alignment.centerRight,
                        child: Text('Forgot Password?',
                            style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: Color(0xFFFF1E00))),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Obx(() => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 15,
                          height: 15,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Transform.scale(
                            scale: 0.7, // controls tick size
                            child: Checkbox(
                              value: auth.agreedToTerms.value,
                              onChanged: auth.toggleAgreement,
                              activeColor: Colors.transparent,
                              checkColor: Colors.black,
                              side: const BorderSide(color: Colors.transparent),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                            ),
                          ),

                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text.rich(
                            TextSpan(
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.33,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                              children: [
                                TextSpan(text: 'By tapping "Sign Up" or "Log in" you agree to Good Eats Rewards '),
                                TextSpan(
                                  text: 'Terms and Conditions',
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
                                ),
                                TextSpan(text: ' and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )),
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: 280,
                        height: 54,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: auth.login,
                          child: const Text('Login',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.white,
                              )),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 90),
                      child: Row(
                        children: [
                          Expanded(child: Divider(color: Color(0x3D000000), thickness: 0.95)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'or',
                              style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w400, fontSize: 14),
                            ),
                          ),
                          Expanded(child: Divider(color: Color(0x3D000000), thickness: 0.95)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildSocialButton('Google', 'assets/Google.png', onTap: () {
                          Get.find<AuthController>().googleSignIn();
                        }),
                        const SizedBox(width: 20),
                        _buildSocialButton('Apple', 'assets/Apple.png'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Don’t have account? ',
                              style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Color(0xCC000000),
                                  letterSpacing: 1)),
                          GestureDetector(
                            onTap: () => Get.to(() => SignUpScreen()),
                            child: const Text('Sign Up',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Color(0xFFFF1E00),
                                  letterSpacing: 1,
                                )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(String text, String iconPath, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 125,
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0x1A000000), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, width: 20),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
