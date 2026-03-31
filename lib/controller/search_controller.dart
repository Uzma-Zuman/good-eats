import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchController extends GetxController {
  final TextEditingController controller = TextEditingController();
  final selectedIndex = 2.obs;
  final hasSearched = false.obs;

  void handleSearch(String query) {
    if (query.trim().isNotEmpty) {
      hasSearched.value = true;
    }
  }

  void onTabTapped(int index, BuildContext context) {
    if (index == selectedIndex.value && index != 1) return;
    selectedIndex.value = index;
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushNamed(context, '/scanner');
        break;
      case 2:
        break;
    }
  }
}
