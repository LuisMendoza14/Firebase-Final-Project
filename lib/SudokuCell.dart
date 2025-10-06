import 'package:flutter/material.dart';

class SudokuCell extends StatelessWidget {
  const SudokuCell({
    super.key,
    required this.value,
    required this.onTap,
    required this.isVisible,
  });

  final int value;
  final bool isVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // The InkWell widget makes its child tappable and shows a ripple effect.
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
            width: 0.5, // Thinner border for individual cells
          ),
        ),
        child: Center(
          child: Text(
            // Display the number, or an empty string if it's 0
            isVisible ? value.toString() : '',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
