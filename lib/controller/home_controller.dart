import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../screens/browse.dart';
import '../screens/home screen.dart';
import '../screens/receipt_scanner.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var showDrawer = false.obs;

  final userName = 'Jaane Cooper';
  final points = '562456';

  Future<List<Map<String, dynamic>>> fetchTopPicks() async {
    final snap =
    await FirebaseFirestore.instance.collection('top_picks').get();
    return snap.docs.map((d) => d.data() as Map<String, dynamic>).toList();
  }

  Future<List<Map<String, dynamic>>> fetchJustAdded() async {
    final snap =
    await FirebaseFirestore.instance.collection('just_added').get();
    return snap.docs.map((d) => d.data() as Map<String, dynamic>).toList();
  }

  void onTabTapped(int i) {
    if (i == selectedIndex.value && i != 1) return;
    selectedIndex.value = i;
    switch (i) {
      case 0:
        Get.offAll(() => HomeScreen(showSeeAll: true));
        break;
      case 1:
        Get.to(() => ReceiptScannerScreen());
        break;
      case 2:
        Get.to(() => SearchScreen());
        break;
    }
  }

  void toggleDrawer(bool val) => showDrawer.value = val;
}
