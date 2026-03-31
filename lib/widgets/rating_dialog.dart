import 'dart:ui';
import 'package:flutter/material.dart';

import '../screens/review_dialog.dart';

class RatingDialog extends StatefulWidget {
  final String storeName;
  const RatingDialog({super.key, required this.storeName});

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  int selectedStars = 0;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blur background
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6.0, sigmaY: 6.0),
          child: Container(
            color: Colors.black.withOpacity(0.2),
          ),
        ),
        DraggableScrollableSheet(
          initialChildSize: 0.65,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Stack(
              children: [
                Container(
                  width: 375,
                  height:469,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 20),
                  child: ListView(
                    controller: scrollController,
                    children: [
                      const SizedBox(height: 16),
                      Center(
                        child: Text(
                          'Review this Store',
                          style: const TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            height: 1.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Text(
                          'How would you rate ${widget.storeName}?',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w400,
                            fontSize: 12,
                            height: 1.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: Container(
                          width: 220,
                          height: 66,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F7F7),
                            borderRadius: BorderRadius.circular(13.66),
                            border: Border.all(
                              color: const Color(0x10000000),
                              width: 0.76,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(5, (index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedStars = index + 1;
                                  });
                                },
                                child: Container(
                                  width: 33.333,
                                  height: 33.333,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 2),
                                  child: Center(
                                    child: Image.asset(
                                      index < selectedStars
                                          ? 'assets/star_fill.png'
                                          : 'assets/star_outlined.png',
                                      width: 28,
                                      height: 28,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: 341,
                        height: 191,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F7F7),
                          borderRadius: BorderRadius.circular(18.8),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.5),
                            width: 0.94,
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: TextField(
                          controller: _controller,
                          maxLines: null,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            height: 1.0,
                            color: Color(0x80000000),
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Enter message',
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              height: 1.0,
                              color: Color(0x80000000),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: SizedBox(
                          width: 280,
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context); // close the rating dialog first
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Submit',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Close Icon
                Positioned(
                  top: 8.78,
                  right: 12.78,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.close,
                        size: 25.4375,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}