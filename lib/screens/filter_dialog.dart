import 'package:flutter/material.dart';

class FilterDialog extends StatefulWidget {
  @override
  _FilterDialogState createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  double distance = 10;
  double price = 10;
  int selectedStars = 3;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.only(top: 300),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        width: 375,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const Spacer(),
                  const Text(
                    'Filter',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xFF23262F),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const Icon(
                      Icons.close,
                      size: 25,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Distance Label
              const Text(
                'Distance',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xFF23262F),
                ),
              ),
              const SizedBox(height: 12),

              // Distance Labels
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(5, (index) {
                    return Text(
                      '${index * 5}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 0.1),

              // Distance Slider
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 3,
                  activeTrackColor: const Color(0xFFFF1E00),
                  inactiveTrackColor: const Color(0xFFFF1E00).withOpacity(0.2),
                  thumbColor: const Color(0xFFFF1E00),
                  overlayColor: const Color(0x33FF1E00),
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
                ),
                child: Slider(
                  min: 0,
                  max: 20,
                  divisions: 4,
                  value: distance,
                  onChanged: (value) {
                    setState(() => distance = value);
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Price Label
              const Text(
                'Price',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xFF23262F),
                ),
              ),
              const SizedBox(height: 8),

              // Price Labels
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(5, (index) {
                    return Text(
                      '\$${index * 5}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 0.1),

              // Price Slider
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 3,
                  activeTrackColor: const Color(0xFFFF1E00),
                  inactiveTrackColor: const Color(0xFFFF1E00).withOpacity(0.2),
                  thumbColor: const Color(0xFFFF1E00),
                  overlayColor: const Color(0x33FF1E00),
                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
                ),
                child: Slider(
                  min: 0,
                  max: 20,
                  divisions: 4,
                  value: price,
                  onChanged: (value) {
                    setState(() => price = value);
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Rating Label
              const Text(
                'Rating',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xFF23262F),
                ),
              ),
              const SizedBox(height: 8),

              // Rating Stars
        Center(
          child: Container(
                width: 264,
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
                        width: 38.333,
                        height: 38.333,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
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

              const SizedBox(height: 12),

              // Apply Button
              Center(
                child: SizedBox(
                  width: 280,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF141414),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, {
                        'distance': distance,
                        'price': price,
                        'rating': selectedStars,
                      });
                    },
                    child: const Text(
                      'Apply',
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
      ),
    );
  }
}
