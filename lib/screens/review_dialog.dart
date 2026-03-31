import 'dart:ui';
import 'package:flutter/material.dart';

import '../widgets/rating_dialog.dart';

class ReviewDialog extends StatelessWidget {
  const ReviewDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
          child: Container(color: Colors.black.withOpacity(0.2)),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.92,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          builder: (_, controller) => Container(
            width: 375,
            height: 796,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  width: 375,
                  height: 74,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Niki’s Pizza",
                        style: TextStyle(
                          fontFamily: 'Public Sans',
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.close,
                          size: 30.4375,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Reviews',
                  style: TextStyle(
                    fontFamily: 'Public Sans',
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: Column(
                    children: [
                      _filterButton('Highest to Lowest'),
                      const SizedBox(height: 8),
                      _filterButton('Lowest to Highest'),
                      const SizedBox(height: 8),
                      _filterButton('Recent'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Review cards + pagination + button in one scrollable column
                Expanded(
                  child: ListView(
                    controller: controller,
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    children: [
                      const _ReviewCard(
                        name: 'Eugene Tackle',
                        date: '2/6/2025',
                        review: 'The pizza here is top tier! Loved how fast it came out. Going back for sure!',
                        rating: 5,
                      ),
                      const _ReviewCard(
                        name: 'Yang Paul',
                        date: '3/18/2025',
                        review: 'I ate 3 whole pies and didn’t enjoy it to be honest. Sure I ate them all but it was okay.',
                        rating: 4,
                      ),
                      const _ReviewCard(
                        name: 'Moit Incredible',
                        date: '2/27/2025',
                        review: 'Pizza was good, I’m lactose intolerant so I had to use the bathroom. Guess I was in there too long so they kicked me out.',
                        rating: 5,
                      ),
                      const SizedBox(height: 20),

                      // Pagination and button inside main content
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _arrowButton(Icons.arrow_back_ios_new),
                          Row(
                            children: [
                              _pageNumber('1', isActive: true),
                              SizedBox(width: 10),  // <-- Add spacing here
                              _pageNumber('2'),
                              SizedBox(width: 10),
                              _pageNumber('3'),
                              SizedBox(width: 10),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text('...', style: TextStyle(fontSize: 20)),
                              ),
                              SizedBox(width: 10),
                              _pageNumber('10'),
                            ],
                          ),
                          _arrowButton(Icons.arrow_forward_ios),
                        ],
                      ),


                      const SizedBox(height: 24),
                      Align(
                        alignment: Alignment.center,
                        child: SizedBox(
                          width: 280,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                barrierDismissible: true,
                                builder: (BuildContext context) {
                                  return Dialog(
                                    backgroundColor: Colors.transparent,
                                    insetPadding: EdgeInsets.zero,
                                    child: RatingDialog(storeName: 'Good Eats'), // change store name if dynamic
                                  );
                                },
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Leave a Review!',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  static Widget _filterButton(String label) {
    return Container(
      width: 341,
      height: 55,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE3E3E3),
          width: 0.94,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
          fontSize: 14,
          color: Colors.black,
          letterSpacing: -0.02,
          height: 1.0,
        ),
      ),
    );
  }

  static Widget _arrowButton(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14), // Adjust as needed
      child: Container(
        width: 34.84,
        height: 34.84,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.71),
          border: Border.all(
            width: 1.09,
            color: const Color(0x800B2236), // #0B2236 with 50% opacity
          ),
        ),
        child: Center(
          child: Icon(
            icon,
            size: 10.16, // accurate arrow size
            color: const Color(0x800B2236), // 50% opacity
          ),
        ),
      ),
    );
  }



  static Widget _pageNumber(String number, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      width: isActive ? 34.13 : null,
      height: isActive ? 35.06 : null,
      padding: isActive
          ? const EdgeInsets.symmetric(vertical: 6.53, horizontal: 13.06)
          : EdgeInsets.zero,
      decoration: isActive
          ? BoxDecoration(
        color: const Color(0xFFFF1E00),
        borderRadius: BorderRadius.circular(8.71),
      )
          : null,
      alignment: Alignment.center,
      child: Text(
        number,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          fontSize: 15.24,
          color: isActive ? Colors.white : const Color(0xFF0B2236),
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String date;
  final String review;
  final int rating;

  const _ReviewCard({
    required this.name,
    required this.date,
    required this.review,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name + Stars
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1),
                    child: Image.asset(
                      index < rating
                          ? 'assets/star_fill.png'
                          : 'assets/star_outlined.png',
                      width: 14,
                      height: 14,
                    ),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 1),
          Text(
            date,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 12.01,
              color: Color(0x80000000),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            review,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: Color(0x80000000),
            ),
          ),
        ],
      ),
    );
  }
}
