import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import '../controller/home_controller.dart';
import '../widgets/cardsize.dart';
import '../widgets/custom_nav_bar.dart';
import '../widgets/foodcard.dart';
import 'food_detail.dart';
import 'nikki pizza.dart';
import 'receipt_scanner.dart';
import 'order_history.dart';
import 'setting.dart';
import 'favourite.dart';
import 'account_detail.dart';


class HomeScreen extends StatelessWidget {
  final bool showSeeAll;
  const HomeScreen({this.showSeeAll = false, super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeController());
    c.toggleDrawer(false);

    return Obx(
          () => Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  // Header Image + Avatar/Menu
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 178,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/Home.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 57,
                        left: 16,
                        child: CircleAvatar(
                          radius: 22,
                          backgroundImage:
                          AssetImage('assets/photo.png'),
                        ),
                      ),
                      Positioned(
                        top: 67,
                        left: 68,
                        child: Text.rich(
                          TextSpan(
                            text: 'Hi, ',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w300,
                              fontSize: 16,
                              color: Color(0xFF23262F),
                            ),
                            children: [
                              TextSpan(
                                text: c.userName,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Color(0xFF23262F),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: 57,
                        left: MediaQuery.of(context).size.width -
                            44 -
                            16,
                        child: GestureDetector(
                          onTap: () => c.toggleDrawer(true),
                          child: Image.asset(
                            'assets/menu_icon.png',
                            width: 44,
                            height: 44,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Content
                  Transform.translate(
                    offset: const Offset(0, -57),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          // Top Picks header
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Top Picks',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 21.58,
                                  color: Color(0xFF23262F),
                                ),
                              ),
                              showSeeAll
                                  ? GestureDetector(
                                onTap: () => Get.to(
                                        () => const NikisPizzaScreen()),
                                child: Row(
                                  children: [
                                    const Text(
                                      'See All',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight:
                                        FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xFF301820),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Image.asset(
                                      'assets/see all.png',
                                      width: 26,
                                      height: 26,
                                    ),
                                  ],
                                ),
                              )
                                  : Container(
                                width: 102,
                                height: 30,
                                decoration: BoxDecoration(
                                  color:
                                  const Color(0xFFFF1E00),
                                  borderRadius:
                                  BorderRadius.circular(7.08),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/coin.png',
                                      width: 18,
                                      height: 18,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(c.points,
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontWeight:
                                          FontWeight.w500,
                                          fontSize: 12,
                                          color: Colors.white,
                                        )),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Top picks cards
                          FutureBuilder<List<Map<String, dynamic>>>(
                            future: c.fetchTopPicks(),
                            builder: (_, snap) {
                              if (!snap.hasData) {
                                return const Center(
                                  child:
                                  CircularProgressIndicator(),
                                );
                              }
                              final items = snap.data!;
                              return Row(
                                children: items.map((item) {
                                  return Expanded(
                                    child: FoodCard(
                                      imagePath:
                                      item['imagePath'],
                                      title: item['title'],
                                      rating: (item['rating']
                                      as num)
                                          .toDouble(),
                                      reviews:
                                      item['reviews'] as int,
                                      size: CardSize.small,
                                      isFavorite:
                                      item['isFavorite'] as bool,
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          // Just added header
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Just Added',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 22,
                                  color: Color(0xFF23262F),
                                ),
                              ),
                              if (showSeeAll)
                                Row(
                                  children: [
                                    const Text(
                                      'See All',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight:
                                        FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xFF301820),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Image.asset(
                                      'assets/see all.png',
                                      width: 26,
                                      height: 26,
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Just added cards
                          FutureBuilder<List<Map<String, dynamic>>>(
                            future: c.fetchJustAdded(),
                            builder: (_, snap) {
                              if (!snap.hasData) {
                                return const Center(
                                  child:
                                  CircularProgressIndicator(),
                                );
                              }
                              final items = snap.data!;
                              return Column(
                                children: items.map((item) {
                                  return GestureDetector(
                                    onTap: () => showDialog(
                                      context: context,
                                      builder: (_) =>
                                          FoodDetailDialog(onClose: () => Navigator.pop(context)),
                                    ),
                                    child: FoodCard(
                                      imagePath:
                                      item['imagePath'],
                                      title: item['title'],
                                      rating: (item['rating']
                                      as num)
                                          .toDouble(),
                                      reviews:
                                      item['reviews'] as int,
                                      size: CardSize.large,
                                      isFavorite:
                                      item['isFavorite'] as bool,
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                          const SizedBox(height: 90),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Drawer overlay
            if (c.showDrawer.value)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => c.toggleDrawer(false),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      color: Colors.black.withOpacity(0.3),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child:
                        MenuDrawer(onClose: () => c.toggleDrawer(false)),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: c.showDrawer.value
            ? const SizedBox.shrink()
            : CustomBottomNavBar(
          selectedIndex: c.selectedIndex.value,
          onTap: c.onTabTapped,
        ),
      ),
    );
  }
}


class MenuDrawer extends StatelessWidget {
  final VoidCallback onClose;
  const MenuDrawer({required this.onClose, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 297,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
      ),
      child: Stack(
        children: [
          Container(
            width: 297,
            height: 245,
            decoration: const BoxDecoration(
              color: Color(0xFFFF1E00),
              borderRadius: BorderRadius.only(topRight: Radius.circular(20)),
            ),
            child: Stack(children: [
              Positioned(
                top: 16,
                left: 10,
                child: GestureDetector(
                  onTap: onClose,
                  child: Image.asset(
                    'assets/cross.png',
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const Positioned(
                top: 69,
                left: 80,
                child: Image(
                  image: AssetImage('assets/login_logo.png'),
                  width: 135.74,
                  height: 122.26,
                ),
              ),
            ]),
          ),
          Positioned(
            top: 245,
            child: Container(
              width: 297,
              height: MediaQuery.of(context).size.height - 245,
              padding: const EdgeInsets.only(top: 25, left: 16, right: 16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: const [
                    Text(
                      'HI Yang',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Points',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                  ]),
                  const SizedBox(height: 20),
                  _menuButton(context, 'Favorites', () {
                    onClose();
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => FavoritesScreen()));
                  }),
                  _menuButton(context, 'Order History', () {
                    onClose();
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderHistoryScreen()));
                  }),
                  _menuButton(context, 'Referrals', () {
                    onClose();
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => AccountDetailsScreen()));
                  }),
                  _menuButton(context, 'Settings', () {
                    onClose();
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => SettingsScreen()));
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuButton(BuildContext context, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 254,
        height: 50,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.5), width: 0.5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                ),
              ),
              Opacity(
                opacity: 0.9,
                child: Image.asset(
                  'assets/menu-arrow.png',
                  width: 24,
                  height: 24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
