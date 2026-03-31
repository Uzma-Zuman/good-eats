import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:good_eats/widgets/rating_dialog.dart';

import '../screens/review_dialog.dart';

class OrderCard extends StatefulWidget {
  final String image;
  final String title;
  final String redeemed;
  final int points;
  final String date;
  final String total;
  final bool isFavorite;
  final bool isNikiHistory;

  const OrderCard({
    super.key,
    required this.image,
    required this.title,
    required this.redeemed,
    required this.points,
    required this.date,
    required this.total,
    this.isFavorite = false,
    this.isNikiHistory = false,
  });

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  bool? _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  Future<void> _toggleFavorite() async {
    final col = FirebaseFirestore.instance.collection('favorites');
    final query = await col
        .where('title', isEqualTo: widget.title)
        .where('imagePath', isEqualTo: widget.image)
        .get();

    if (query.docs.isNotEmpty) {
      for (final doc in query.docs) {
        await doc.reference.delete();
      }
      setState(() => _isFavorite = false);
    } else {
      await col.add({
        'title': widget.title,
        'imagePath': widget.image,
        'rating': 4.9,
        'reviews': widget.points,
        'size': 'large',
      });
      setState(() => _isFavorite = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343,
      height: 121.42,
      margin: const EdgeInsets.only(bottom: 16, right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        borderRadius: BorderRadius.circular(13.82),
        border: Border.all(
          width: 0.77,
          color: const Color(0xFF000000).withOpacity(0.06),
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Row(
              children: [
                const SizedBox(width: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(14.73),
                  child: Image.asset(
                    widget.image,
                    width: 115.35,
                    height: 101.18,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontFamily: 'Public Sans',
                            fontWeight: FontWeight.w600,
                            fontSize: 14.02,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 6),
                        _infoRow('Redeemed:', widget.redeemed),
                        _infoRow('Points:', '${widget.points}'),
                        _infoRow('Date:', widget.date),
                        if (!widget.isNikiHistory) _infoRow('Total:', widget.total),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => const ReviewDialog(),
                );
              },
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
                    const Text(
                      '4.9',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (!widget.isNikiHistory)
            Positioned(
              bottom: 10,
              right: 10,
              child: GestureDetector(
                onTap: _toggleFavorite,
                child: Container(
                  width: 29.48,
                  height: 29.48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 1.03, color: Colors.white),
                    borderRadius: BorderRadius.circular(8.04),
                  ),
                  child: Center(
                    child: Image.asset(
                      _isFavorite == true ? 'assets/filled.png' : 'assets/unfilled.png',
                      width: 25,
                      height: 25,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12.01,
            color: Color(0x80000000),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            fontSize: 12.01,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
