import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class OrderHistoryController extends GetxController {
  var selectedIndex = 0.obs;

  final tabs = ['All Orders', 'Redeemed', 'Receipts'];

  String get currentCollection {
    switch (selectedIndex.value) {
      case 0:
        return 'all_orders';
      case 1:
        return 'redeemed_orders';
      case 2:
        return 'receipt_orders';
      default:
        return 'all_orders';
    }
  }

  Future<List<Map<String, dynamic>>> fetchOrders() async {
    final snapshot = await FirebaseFirestore.instance.collection(currentCollection).get();
    return snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();
  }
}
