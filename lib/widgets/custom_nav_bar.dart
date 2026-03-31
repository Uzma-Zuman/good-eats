import 'package:flutter/material.dart';

import '../screens/receipt_scanner.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    Key? key,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // Bottom Bar Background
          Container(
            height: 90,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: Color(0xFFE9EDF5),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  iconPath: 'assets/home-2.png',
                  selectedIconPath: 'assets/home_selected.png',
                  label: 'Home',
                  isSelected: selectedIndex == 0,
                  onTap: () => onTap(0),
                ),

                SizedBox(width: 64), // Spacer for Camera
                _NavItem(
                  iconPath: 'assets/browse.png',
                  selectedIconPath: 'assets/browse_selected.png',
                  label: 'Browse',
                  isSelected: selectedIndex == 2,
                  onTap: () => onTap(2),
                ),
              ],
            ),
          ),

          // Floating Camera Button Positioned
          Positioned(
            top: -38,
            left: MediaQuery.of(context).size.width / 2 - 32,
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => onTap(1), // 🔁 This now goes through your main screen's _onTap logic
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Color(0xFFFF1E00),
                      border: Border.all(color: Colors.white, width: 3),
                      borderRadius: BorderRadius.circular(52),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/camera.png',
                        width: 28,
                        height: 28,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Camera',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xFF23262F),
                  ),
                ),
              ],
            ),
          )

        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String iconPath;
  final String selectedIconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.iconPath,
    required this.selectedIconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 12),
          Image.asset(
            isSelected ? selectedIconPath : iconPath,
            width: 24,
            height: 24,
          ),
          SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              height: 1.0,
              letterSpacing: 0.0,
              color: isSelected ? Color(0xFF23262F) : Color(0xFF7287A8),
            ),
          ),
        ],
      ),
    );
  }
}

