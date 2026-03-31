import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../screens/food_detail.dart';
import 'cardsize.dart';

class FoodCard extends StatefulWidget {
  final String imagePath;
  final String title;
  final double rating;
  final int reviews;
  final CardSize size;
  final bool isFavorite;

  const FoodCard({
    required this.imagePath,
    required this.title,
    required this.rating,
    required this.reviews,
    required this.size,
    this.isFavorite = false,
    super.key,
  });

  @override
  State<FoodCard> createState() => _FoodCardState();
}

class _FoodCardState extends State<FoodCard> {
  bool? _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  Future<void> _toggleFavorite() async {
    final col = FirebaseFirestore.instance.collection('favorites');

    final existing = await col
        .where('title', isEqualTo: widget.title)
        .where('imagePath', isEqualTo: widget.imagePath)
        .get();

    if (existing.docs.isNotEmpty) {
      for (final doc in existing.docs) {
        await doc.reference.delete();
      }
      setState(() => _isFavorite = false);
    } else {
      await col.add({
        'title': widget.title,
        'imagePath': widget.imagePath,
        'rating': widget.rating,
        'reviews': widget.reviews,
        'size': widget.size.name,
      });
      setState(() => _isFavorite = true);
    }
  }

  void _showDetailDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.transparent,
      builder: (context) => FoodDetailDialog(onClose: () => Navigator.of(context).pop()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLarge = widget.size == CardSize.large;
    final double cardWidth = isLarge ? 343 : 165.73;
    final double cardHeight = isLarge ? 223.75 : 156.37;
    final double imageHorizontalPadding = isLarge ? 10.72 : 5.62;

    return Container(
      width: cardWidth,
      height: cardHeight,
      margin: EdgeInsets.only(bottom: isLarge ? 15 : 0),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12.94),
        border: Border.all(
          width: 0.72,
          color: const Color(0xFF000000).withOpacity(0.06),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: isLarge ? 10.72 : 5.62,
            left: imageHorizontalPadding,
            right: imageHorizontalPadding,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(isLarge ? 19.74 : 13.79),
              child: Image.asset(
                widget.imagePath,
                width: isLarge ? 322.9 : 155.43,
                height: isLarge ? 150.06 : 104.87,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: isLarge ? 20.1 : 12.17,
            left: isLarge ? 280.09 : 125.09,
            child: GestureDetector(
              onTap: _toggleFavorite,
              child: Container(
                width: isLarge ? 29.48 : 20.6,
                height: isLarge ? 29.48 : 20.6,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    width: isLarge ? 1.03 : 0.72,
                    color: Colors.white,
                  ),
                  borderRadius: BorderRadius.circular(isLarge ? 8.04 : 5.62),
                ),
                child: Center(
                  child: Image.asset(
                    _isFavorite == true ? 'assets/filled.png' : 'assets/unfilled.png',
                    width: isLarge ? 20 : 15,
                    height: isLarge ? 20 : 15,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: isLarge ? 165 : 115,
            left: isLarge ? 10.72 : 7.49,
            child: GestureDetector(
              onTap: () => _showDetailDialog(context),
              child: Text(
                widget.title,
                style: TextStyle(
                  fontFamily: 'Public Sans',
                  fontWeight: FontWeight.w600,
                  fontSize: isLarge ? 18.76 : 13.11,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Positioned(
            top: isLarge ? 195 : 135,
            left: isLarge ? 10.72 : 7.49,
            child: Row(
              children: [
                Image.asset(
                  'assets/star.png',
                  width: isLarge ? 11.68 : 8.16,
                  height: isLarge ? 11.68 : 8.16,
                ),
                const SizedBox(width: 4),
                Text(
                  '${widget.rating} (${widget.reviews})',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    fontSize: isLarge ? 11.68 : 8.16,
                    color: const Color(0x99000000),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
