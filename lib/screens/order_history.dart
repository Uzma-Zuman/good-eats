import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/order_controller.dart';
import '../widgets/ordercard.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OrderHistoryController c = Get.put(OrderHistoryController());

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
                'Order History',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 22,
                  height: 1.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: 117,
            child: Container(
              width: 375,
              height: 695,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Obx(() => Container(
                    width: 343,
                    height: 50,
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F1F1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: List.generate(c.tabs.length, (index) {
                        final isSelected = c.selectedIndex.value == index;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => c.selectedIndex.value = index,
                            child: Container(
                              height: 44,
                              margin: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.black : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                c.tabs[index],
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: isSelected ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  )),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Obx(() => FutureBuilder<List<Map<String, dynamic>>>(
                      future: c.fetchOrders(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(child: CircularProgressIndicator());
                        }
                        final data = snapshot.data!;
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            final order = data[index];
                            return OrderCard(
                              image: order['image'],
                              title: order['title'],
                              redeemed: order['redeemed'],
                              points: order['points'],
                              date: order['date'],
                              total: order['total'],
                            );
                          },
                        );
                      },
                    )),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
