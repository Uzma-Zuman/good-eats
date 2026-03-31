import 'package:flutter/material.dart';

class ToggleSwitch extends StatelessWidget {
  final List<String> options;
  final String selectedOption;
  final void Function(String) onToggle;
  final Color unselectedColor;

  const ToggleSwitch({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.onToggle,
    this.unselectedColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 1.5, color: Colors.grey.shade300),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, Color.fromRGBO(153, 153, 153, 0)],
        ),
        color: const Color(0xFFF1F1F1),
      ),
      child: Row(
        children: options.map((label) {
          final isSelected = selectedOption == label;
          return Expanded(
            child: GestureDetector(
              onTap: () => onToggle(label),
              child: Container(
                margin: const EdgeInsets.all(5),
                height: 50,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.black : unselectedColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
