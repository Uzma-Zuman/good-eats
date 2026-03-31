import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class NikisPizzaController extends GetxController {
  var isRedeemSelected = true.obs;

  Stream<List<Map<String, dynamic>>> get redeemStream =>
      FirebaseFirestore.instance.collection('redeems').snapshots().map(
            (snap) => snap.docs.map((d) => d.data() as Map<String, dynamic>).toList(),
      );

  Stream<List<Map<String, dynamic>>> get historyStream =>
      FirebaseFirestore.instance.collection('nikis_history').snapshots().map(
            (snap) => snap.docs.map((d) => d.data() as Map<String, dynamic>).toList(),
      );

  void toggleTab(String value) {
    isRedeemSelected.value = value == 'Redeem';
  }
}
