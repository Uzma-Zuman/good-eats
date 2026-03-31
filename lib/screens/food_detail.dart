import 'package:flutter/material.dart';
import 'dart:ui';

class FoodDetailDialog extends StatelessWidget {
  final VoidCallback onClose;

  const FoodDetailDialog({super.key, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(color: Colors.black.withOpacity(0.3)),
        ),
        Positioned(
          top: 239,
          left: 0,
          right: 0,
          child: Container(
            height: 573,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Container(
                  height: 74,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Stack(
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            'Cheese Burger',
                            style: TextStyle(
                              fontFamily: 'Public Sans',
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              color: Colors.black,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 22,
                        top: 16,
                        child: GestureDetector(
                          onTap: onClose,
                          child: const Icon(Icons.close, size: 20),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(27),
                  child: Image.asset(
                    'assets/food15.png',
                    width: 335,
                    height: 234,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 4),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Ingredients',
                      style: TextStyle(
                        fontFamily: 'Public Sans',
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: Colors.black,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView(
                      children: const [
                        IngredientItem(text: 'Pizza was good, I’m lactose intolerant so I had'),
                        IngredientItem(text: 'to use the bathroom - Guess I was in there'),
                        IngredientItem(text: 'too long so they kicked me out!'),
                        IngredientItem(text: 'Pizza was good, I’m lactose intolerant so I had'),
                        IngredientItem(text: 'to use the bathroom - Guess I was in there'),
                        IngredientItem(text: 'too long so they kicked me out!'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 1),
                Container(
                  width: 280,
                  height: 54,
                  margin: const EdgeInsets.only(bottom: 64),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141414),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Add to favourites',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: Colors.white,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class IngredientItem extends StatelessWidget {
  final String text;

  const IngredientItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              "•",
              style: TextStyle(
                color: Colors.black,
                fontSize: 14,
                decoration: TextDecoration.none,
                height: 1.0,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Colors.black.withOpacity(0.5),
                height: 1,
                decoration: TextDecoration.none,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}



