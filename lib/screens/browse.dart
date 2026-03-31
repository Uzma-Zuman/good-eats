import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/cardsize.dart';
import '../widgets/custom_nav_bar.dart';
import '../widgets/foodcard.dart';
import 'filter_dialog.dart';
import 'nikki pizza.dart';

class SearchScreen extends StatelessWidget {
  final SearchController controller = Get.put(SearchController());

  Stream<List<Map<String, dynamic>>> get _topPicksStream =>
      FirebaseFirestore.instance.collection('top_picks')
          .snapshots()
          .map((snap) =>
          snap.docs.map((d) => d.data() as Map<String, dynamic>).toList());

  Stream<List<Map<String, dynamic>>> get _justAddedStream =>
      FirebaseFirestore.instance.collection('just_added')
          .snapshots()
          .map((snap) =>
          snap.docs.map((d) => d.data() as Map<String, dynamic>).toList());

  @override
  Widget build(BuildContext context) {
    return Obx(() =>
        Scaffold(
          backgroundColor: Colors.white,
          bottomNavigationBar: CustomBottomNavBar(
            selectedIndex: controller.selectedIndex.value,
            onTap: (index) => controller.onTabTapped(index, context),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 25),
                  Text(
                    controller.hasSearched.value ? 'Results' : 'Search',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildSearchBar(context),
                  const SizedBox(height: 10),
                  if (!controller.hasSearched
                      .value) _buildFiltersAndCategories(),
                  if (controller.hasSearched.value) _buildSearchResults(),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE3EAF4)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const SizedBox(width: 10),
          Image.asset('assets/browse.png', width: 22.26, height: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller.controller,
              onSubmitted: controller.handleSearch,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Romas Almas',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black54,
                ),
                contentPadding: EdgeInsets.only(bottom: 6),
              ),
            ),
          ),
          GestureDetector(
            onTap: () =>
                showDialog(context: context, builder: (_) => FilterDialog()),
            child: Image.asset('assets/filter.png', width: 30, height: 30),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _buildFiltersAndCategories() {
    return Expanded(
      child: Column(
        children: [
          Wrap(
            spacing: 2,
            runSpacing: 8,
            children: [
              _buildFilterBox('Desserts:', '10km'),
              _buildFilterBox('Price:', '\$15', width: 70),
              _buildFilterBoxWithIcon('Rating:', '4.5'),
              _buildClearBox(),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 164 / 114,
              children: [
                _buildFoodCard('Pizza', 'assets/pizza.png'),
                _buildFoodCard('Burgers', 'assets/burger.png'),
                _buildFoodCard('Chines', 'assets/chines.png'),
                _buildFoodCard('Indian', 'assets/indian.png'),
                _buildFoodCard('Chicken', 'assets/chicken.png'),
                _buildFoodCard('Mexican', 'assets/mexican.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionHeader('Top Picks', showSeeAll: true, onTap: () {
              Get.to(() => const NikisPizzaScreen());
            }),
            const SizedBox(height: 20),
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: _topPicksStream,
              builder: (ctx, snap) {
                if (!snap.hasData)
                  return const Center(child: CircularProgressIndicator());
                final list = snap.data!;
                return Row(
                  children: list.take(2).map((e) {
                    return Expanded(
                      child: FoodCard(
                        imagePath: e['imagePath'],
                        title: e['title'],
                        rating: (e['rating'] as num).toDouble(),
                        reviews: e['reviews'] as int,
                        size: CardSize.small,
                        isFavorite: e['isFavorite'] ?? false,
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 20),
            _buildSectionHeader('Just Added', showSeeAll: true, onTap: () {
              Get.to(() => const NikisPizzaScreen());
            }),
            const SizedBox(height: 20),
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: _justAddedStream,
              builder: (ctx, snap) {
                if (!snap.hasData)
                  return const Center(child: CircularProgressIndicator());
                final list = snap.data!;
                return Column(
                  children: list.map((e) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FoodCard(
                        imagePath: e['imagePath'],
                        title: e['title'],
                        rating: (e['rating'] as num).toDouble(),
                        reviews: e['reviews'] as int,
                        size: CardSize.large,
                        isFavorite: e['isFavorite'] ?? false,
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
    );
  }

  Widget _buildFilterBox(String title, String value, {double width = 92}) {
    return Container(
      width: width,
      height: 27,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(6.45),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Center(
        child: RichText(
          text: TextSpan(
            text: '$title ',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 10,
              color: Color(0xB2141414),
            ),
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 10.75,
                  color: Color(0xFF141414),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBoxWithIcon(String title, String value) {
    return Container(
      width: 86,
      height: 27,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(6.45),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$title ',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 10,
              color: Color(0xB2141414),
            ),
          ),
          Image.asset('assets/star.png', width: 10, height: 10),
          const SizedBox(width: 2),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 10.75,
              color: Color(0xFF141414),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClearBox() {
    return Container(
      width: 68,
      height: 27,
      decoration: BoxDecoration(
        color: const Color(0xFFFF1E00),
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/clear.png', width: 10.75, height: 11.61),
          const SizedBox(width: 4),
          const Text(
            'Clear',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 10.66,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodCard(String title, String imagePath) {
    return Container(
      width: 164,
      height: 114,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        border: Border.all(color: const Color(0xFFF5F5F5), width: 0.72),
        borderRadius: BorderRadius.circular(12.94),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 5,
            left: 5,
            right: 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13.79),
              child: Image.asset(
                imagePath,
                width: 154,
                height: 99.15,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 5,
            left: 5,
            right: 5,
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title,
      {bool showSeeAll = false, VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 21.58,
            color: Color(0xFF23262F),
          ),
        ),
        if (showSeeAll)
          GestureDetector(
            onTap: onTap,
            child: Row(
              children: [
                const Text(
                  'See All',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    height: 1.0,
                    color: Color(0xFF301820),
                  ),
                ),
                const SizedBox(width: 4),
                Image.asset('assets/see all.png', width: 26, height: 26),
              ],
            ),
          ),
      ],
    );
  }
}
