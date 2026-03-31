import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:image_picker/image_picker.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Text Controllers
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final signUpEmail = TextEditingController();
  final signUpPassword = TextEditingController();
  final confirmPassword = TextEditingController();
  final phone = TextEditingController();
  final loginEmail = TextEditingController();
  final loginPassword = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Observables
  final isRestaurant = true.obs;
  final agreedToTerms = false.obs;
  final isSendingCode = false.obs;
  final isVerifying = false.obs;
  final email = ''.obs;
  final fullName = ''.obs;
  final profilePhotoUrl = ''.obs;

  late String verificationId;

  void toggleRole(String option) {
    isRestaurant.value = (option == 'Restaurant');
  }

  void toggleAgreement(bool? val) {
    agreedToTerms.value = val ?? false;
  }

  Future<void> signup() async {
    if ([signUpEmail, signUpPassword, confirmPassword, firstName, lastName, phone]
        .any((c) => c.text.isEmpty)) {
      Get.snackbar('Error', 'Please fill in all fields');
      return;
    }
    if (signUpPassword.text != confirmPassword.text) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    try {
      await _auth.createUserWithEmailAndPassword(
        email: signUpEmail.text.trim(),
        password: signUpPassword.text.trim(),
      );

      await saveUserProfile(
        first: firstName.text.trim(),
        last: lastName.text.trim(),
        phone: phone.text.trim(),
      );

      Get.offAllNamed('/login');
      Get.snackbar('Success', 'Registration Successful');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> login() async {
    if (!agreedToTerms.value) {
      Get.snackbar('Error', 'Please agree to terms and conditions');
      return;
    }
    if (loginEmail.text.isEmpty || loginPassword.text.isEmpty) {
      Get.snackbar('Error', 'Email and Password cannot be empty');
      return;
    }

    try {
      await _auth.signInWithEmailAndPassword(
        email: loginEmail.text.trim(),
        password: loginPassword.text.trim(),
      );
      await loadProfile();
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> googleSignIn() async {
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;
      if (user == null) {
        Get.snackbar('Error', 'Google Sign-In failed');
        return;
      }

      fullName.value = user.displayName ?? '';
      email.value = user.email ?? '';
      profilePhotoUrl.value = user.photoURL ?? '';

      await saveUserProfile();

      Get.offAllNamed('/home');
      Get.snackbar('Success', 'Logged in with Google');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> sendCode(String rawPhone) async {
    String phoneFormatted = rawPhone.startsWith('0')
        ? '+92${rawPhone.substring(1)}'
        : '+92$rawPhone';

    if (phoneFormatted.length < 12) {
      Get.snackbar('Error', 'Please enter a valid phone number');
      return;
    }

    isSendingCode.value = true;

    await _auth.verifyPhoneNumber(
      phoneNumber: phoneFormatted,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (_) {},
      verificationFailed: (e) {
        isSendingCode.value = false;
        Get.snackbar('Error', e.message ?? 'Verification failed');
      },
      codeSent: (id, _) {
        verificationId = id;
        isSendingCode.value = false;
        Get.toNamed('/otp', arguments: phoneFormatted);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }
  Future<void> verifyOtp(String code) async {
    if (code.length != 6) return;

    isVerifying.value = true;
    try {
      final cred = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: code.trim(),
      );
      final result = await _auth.signInWithCredential(cred);
      print('✅ OTP verified for UID: ${result.user?.uid}');

      await saveUserProfile(phone: phone.text.trim());
      Get.offNamed('/newpassword');
    } catch (e) {
      print('❌ OTP verification failed: $e');
      Get.snackbar('Error', e.toString());
    } finally {
      isVerifying.value = false;
    }
  }


  Future<void> updatePassword(String newPass, String confirmPass) async {
    if (newPass.isEmpty || confirmPass.isEmpty) {
      Get.snackbar('Error', 'Both fields are required');
      return;
    }
    if (newPass != confirmPass) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    final user = _auth.currentUser;
    if (user == null) {
      Get.snackbar('Error', 'No authenticated user found');
      return;
    }

    try {
      await user.updatePassword(newPass);
      Get.offAllNamed('/login');
      Get.snackbar('Success', 'Password updated successfully');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        Get.snackbar('Error', 'Please re-authenticate to change password.');
      } else {
        Get.snackbar('Error', e.message ?? 'Password update failed');
      }
    }
  }

  Future<void> loadProfile() async {
    final usr = _auth.currentUser;
    if (usr == null) return;

    final doc = await _firestore.collection('users').doc(usr.uid).get();
    final data = doc.data();

    email.value = usr.email ?? '';
    phoneController.text = data?['phone'] ?? '';
    fullName.value = data != null
        ? '${data['firstName']} ${data['lastName']}'
        : (usr.displayName ?? '');
    profilePhotoUrl.value = usr.photoURL ?? '';
  }

  Future<void> saveUserProfile({String? first, String? last, String? phone}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final Map<String, dynamic> data = {
      'email': user.email,
      if (first != null) 'firstName': first,
      if (last != null) 'lastName': last,
      if (phone != null) 'phone': phone,
    };

    await _firestore.collection('users').doc(user.uid).set(data, SetOptions(merge: true));
  }

  Future<void> logout() async {
    await _auth.signOut();
    Get.offAllNamed('/login');
  }
  final pickedImage = Rx<File?>(null);

  Future<void> pickImageFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      pickedImage.value = File(pickedFile.path);
    } else {
      Get.snackbar('Error', 'No image selected');
    }
  }

}
