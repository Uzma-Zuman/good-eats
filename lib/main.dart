import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:good_eats/screens/browse.dart';
import 'package:good_eats/screens/home%20screen.dart';
import 'package:good_eats/screens/my%20profile.dart';
import 'package:good_eats/screens/new_password.dart';
import 'package:good_eats/screens/nikki%20pizza.dart';
import 'package:good_eats/screens/otp_verification.dart';
import 'package:good_eats/screens/splash.dart';
import 'package:good_eats/screens/receipt_scanner.dart';
import 'package:good_eats/screens/favourite.dart';
import 'package:good_eats/screens/order_history.dart';
import 'package:good_eats/screens/account_detail.dart';
import 'package:good_eats/screens/setting.dart';

import 'controller/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  Get.put(AuthController());
  runApp(const GoodEatsApp());
}

class GoodEatsApp extends StatelessWidget {
  const GoodEatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Good Eats',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()),
        GetPage(name: '/scanner', page: () => ReceiptScannerScreen()),
        GetPage(name: '/search', page: () => SearchScreen()),
        GetPage(name: '/nikki', page: () => const NikisPizzaScreen()),
        GetPage(name: '/favorites', page: () => const FavoritesScreen()),
        GetPage(name: '/order-history', page: () => const OrderHistoryScreen()),
        GetPage(name: '/account-detail', page: () => const AccountDetailsScreen()),
        GetPage(name: '/settings', page: () => const SettingsScreen()),
        GetPage(name: '/my-profile', page: () => MyProfileScreen()),
        GetPage(name: '/otp', page: () => OtpVerificationScreen()),
        GetPage(name: '/newpassword', page: () => CreateNewPasswordScreen()),


      ],
    );
  }
}
