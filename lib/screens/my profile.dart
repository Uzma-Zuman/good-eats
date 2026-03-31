import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/phone_number.dart';

class MyProfileScreen extends StatelessWidget {
  MyProfileScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>(); // ✅ safe to call here
    authController.loadProfile();

    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Stack(
        children: [
          Positioned(
            top: 175,
            left: 0,
            right: 0,
            child: Container(
              height: 637,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Obx(() => Column(
                  children: [
                    const SizedBox(height: 70),
                    Text(
                      authController.fullName.value,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 220,
                      height: 54,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF141414),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {}, // Edit profile in future
                        icon: Image.asset('assets/edit.png', width: 24, height: 24),
                        label: const Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextFieldLabel('Email'),
                    ),
                    CustomTextField(
                      hintText: 'Enter your email',
                      controller: TextEditingController(text: authController.email.value),
                      readOnly: true,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                    ),
                    PhoneNumberField(controller: authController.phoneController),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextFieldLabel('Password'),
                    ),
                    CustomTextField(
                      controller: authController.passwordController,
                      isPassword: true,
                      hintImage: 'assets/password.png',
                    ),
                    const SizedBox(height: 60),
                    SizedBox(
                      width: 220,
                      height: 54,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF1E00),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: authController.logout,
                        icon: Image.asset('assets/logout.png', width: 24, height: 24),
                        label: const Text(
                          'Logout',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                )),
              ),
            ),
          ),
          Obx(() => Positioned(
            top: 110,
            left: MediaQuery.of(context).size.width / 2 - 65,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white),
                image: DecorationImage(
                  image: authController.profilePhotoUrl.value.isNotEmpty
                      ? NetworkImage(authController.profilePhotoUrl.value)
                      : const AssetImage('assets/profilephoto.png') as ImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          )),
          Positioned(
            top: 52,
            left: 16,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Image.asset('assets/arrow.png', width: 42, height: 42),
            ),
          ),
          const Positioned(
            top: 58,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'My Profile',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
