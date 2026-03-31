import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_eats/screens/login_screen.dart';
import '../controller/auth_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/phone_number.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.put(AuthController());

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/signup.png', fit: BoxFit.cover),
          ),
          Positioned(
            top: 59,
            left: 18,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const SizedBox(
                width: 42,
                height: 42,
                child: Image(image: AssetImage('assets/signup-arrow.png')),
              ),
            ),
          ),
          const Positioned(
            top: 110,
            left: 16,
            child: Text(
              'Sign Up',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
          const Positioned(
            top: 146,
            left: 16,
            right: 16,
            child: Text(
              'Enter your credentials to continue',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: Color(0x99FFFFFF),
              ),
            ),
          ),
          Positioned(
            top: 250,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 100, 20, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(22),
                  topRight: Radius.circular(22),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TextFieldLabel('First Name'),
                    CustomTextField(controller: auth.firstName, hintText: 'Joane'),
                    const SizedBox(height: 16),

                    const TextFieldLabel('Last Name'),
                    CustomTextField(controller: auth.lastName, hintText: 'Cooper'),
                    const SizedBox(height: 16),

                    const TextFieldLabel('Email'),
                    CustomTextField(controller: auth.signUpEmail, hintText: 'joannecooper@gmail.com'),
                    const SizedBox(height: 16),

                    PhoneNumberField(controller: auth.phone),
                    const SizedBox(height: 16),

                    const TextFieldLabel('Password'),
                    CustomTextField(
                      controller: auth.signUpPassword,
                      isPassword: true,
                      hintImage: 'assets/password.png',
                    ),
                    const SizedBox(height: 16),

                    const TextFieldLabel('Confirm Password'),
                    CustomTextField(
                      controller: auth.confirmPassword,
                      isPassword: true,
                      hintImage: 'assets/password.png',
                    ),
                    const SizedBox(height: 32),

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
                          onPressed: auth.signup,
                          child: const Text(
                            'SignUp',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 90),
                      child: Row(
                        children: [
                          Expanded(child: Divider(color: Color(0x3D000000), thickness: 0.95)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('or')),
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
                          const Text(
                            'Have an account? ',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Color(0xCC000000),
                              letterSpacing: 1,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Get.to(() => const LoginScreen()),
                            child: const Text(
                              'LogIn',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: Color(0xFFFF1E00),
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Profile Picture Overlay
          Positioned(
            top: 190,
            left: MediaQuery.of(context).size.width / 2 - 65,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 3, color: Colors.white),
                    image: const DecorationImage(
                      image: AssetImage('assets/profile.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Obx(() {
                  final image = auth.pickedImage.value;

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 3, color: Colors.white),
                          image: DecorationImage(
                            image: image != null
                                ? FileImage(image)
                                : const AssetImage('assets/profile.png') as ImageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -10,
                        left: 49,
                        child: GestureDetector(
                          onTap: () => auth.pickImageFromGallery(),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.white, width: 2),
                              image: const DecorationImage(
                                image: AssetImage('assets/gallery.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                })

              ],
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
