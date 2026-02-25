import 'package:flutter/material.dart';

class ToggleSwitch extends StatelessWidget {
  final bool isToggled;
  final VoidCallback onIncrement;

  const ToggleSwitch({
    super.key,
    required this.isToggled,
    required this.onIncrement
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onIncrement,
      child: Container(
        width: 100,
        height: 40,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(colors: [Color(0xFF2D1D3F), Color(0xFF764CA5)]),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 250),
          alignment: isToggled ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFA59ABF),
            ),
          ),
        ),
      ),
    );
  }
}