import 'package:flutter/material.dart';
import '../screens/food_detail.dart';
import '../screens/nikki pizza.dart';
import 'cardsize.dart';
import 'foodcard.dart';

class SearchResultSection extends StatelessWidget {
  final bool showSeeAll;

  const SearchResultSection({super.key, required this.showSeeAll});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        // Top Picks
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NikisPizzaScreen()),
                );
              },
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
            )
                : Container(
              width: 102,
              height: 30,
              decoration: BoxDecoration(
                color: const Color(0xFFFF1E00),
                borderRadius: BorderRadius.circular(7.08),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/coin.png', width: 18, height: 18),
                  const SizedBox(width: 5),
                  const Text(
                    '562456',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: const [
            Expanded(
              child: FoodCard(
                imagePath: 'assets/food1.png',
                title: 'Jasica John',
                rating: 4.9,
                reviews: 123,
                size: CardSize.small,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: FoodCard(
                imagePath: 'assets/food2.png',
                title: 'Jasica John',
                rating: 4.9,
                reviews: 123,
                size: CardSize.small,
                isFavorite: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Just Added
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          ],
        ),
        const SizedBox(height: 20),

        const FoodCard(
          imagePath: 'assets/food3.png',
          title: 'Jasica John',
          rating: 4.9,
          reviews: 123,
          size: CardSize.large,
        ),
        const FoodCard(
          imagePath: 'assets/food4.png',
          title: 'Jasica John',
          rating: 4.9,
          reviews: 123,
          size: CardSize.large,
          isFavorite: true,
        ),
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              barrierDismissible: true,
              barrierColor: Colors.transparent,
              builder: (context) => FoodDetailDialog(
                onClose: () => Navigator.of(context).pop(),
              ),
            );
          },
          child: const FoodCard(
            imagePath: 'assets/food15.png',
            title: 'Jasica John',
            rating: 4.9,
            reviews: 123,
            size: CardSize.large,
            isFavorite: true,
          ),
        ),
        const SizedBox(height: 90),
      ],
    );
  }
}
