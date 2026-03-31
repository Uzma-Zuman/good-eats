import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/nikis_controller.dart';
import '../widgets/toggle_button.dart';
import '../widgets/rating_dialog.dart';
import '../widgets/ordercard.dart';

class NikisPizzaScreen extends StatelessWidget {
  const NikisPizzaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NikisPizzaController c = Get.put(NikisPizzaController());

    return Scaffold(
      backgroundColor: const Color(0xFFFF1E00),
      body: Stack(
        children: [
          Positioned(
            top: 52,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Image.asset('assets/arrow.png', width: 42, height: 42),
            ),
          ),
          Positioned(
            top: 62,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Niki's Pizza",
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: 117,
            left: 0,
            right: 0,
            child: SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height - 117,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Obx(
                            () => ToggleSwitch(
                          options: ['Redeem', 'History'],
                          selectedOption: c.isRedeemSelected.value ? 'Redeem' : 'History',
                          onToggle: c.toggleTab,
                          unselectedColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: Obx(() {
                        return StreamBuilder<List<Map<String, dynamic>>>(
                          stream: c.isRedeemSelected.value
                              ? c.redeemStream
                              : c.historyStream,
                          builder: (ctx, snap) {
                            if (!snap.hasData) {
                              return const Center(child: CircularProgressIndicator());
                            }
                            final list = snap.data!;
                            if (list.isEmpty) {
                              return Center(
                                  child: Text(c.isRedeemSelected.value
                                      ? 'No redeem options'
                                      : 'No history yet'));
                            }
                            return ListView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: list.length,
                              itemBuilder: (ctx, i) {
                                final e = list[i];
                                return c.isRedeemSelected.value
                                    ? _redeemCard(
                                  imagePath: e['image'],
                                  title: e['title'],
                                  points: e['points'],
                                  context: context,
                                )
                                    : OrderCard(
                                  image: e['image'] ?? 'assets/default.png',
                                  title: e['title'] ?? 'Unknown',
                                  redeemed: e['redeemed'] ?? 'N/A',
                                  points: e['points'] ?? 0,
                                  date: e['date'] ?? 'Unknown',
                                  total: e['total'] ?? '\$0.00',
                                  isFavorite: e['isFavorite'] ?? false,
                                  isNikiHistory: true,
                                );
                              },
                            );
                          },
                        );
                      }),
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

  Widget _redeemCard({
    required String imagePath,
    required String title,
    required int points,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 121.42,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.82),
        border: Border.all(width: 0.77, color: const Color(0xFF000000).withOpacity(0.06)),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              const SizedBox(width: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(14.73),
                child: Image.asset(imagePath,
                    width: 115.35, height: 101.18, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      Text(title,
                          style: const TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 14.02,
                            color: Colors.black,
                          )),
                      const SizedBox(height: 2),
                      Row(children: [
                        const Text('Points:', style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 12.01,
                          color: Color(0x80000000),
                        )),
                        const SizedBox(width: 4),
                        Text('$points', style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: 12.01,
                          color: Colors.black,
                        )),
                      ]),
                      const SizedBox(height: 12),
                      Container(
                        width: 195,
                        height: 26,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF1E00),
                          borderRadius: BorderRadius.circular(5.84),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Redeem',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: () => _showRating(context, title),
              child: Container(
                width: 42,
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/star.png', width: 8.7, height: 8.7),
                    const SizedBox(width: 4),
                    const Text('4.9',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          fontSize: 10,
                          color: Colors.black,
                        )),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showRating(BuildContext context, String storeName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => RatingDialog(storeName: storeName),
    );
  }
}
