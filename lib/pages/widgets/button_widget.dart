import 'package:flutter/material.dart';
import 'package:ramadan_app_ui/utils/app_colors.dart';

class CustomButtonWidget extends StatelessWidget {
  final double width;
  final double height;
  final Widget child;
  final VoidCallback onTap;

  const CustomButtonWidget({
    super.key,
    required this.width,
    required this.height,
    required this.child,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFFFFF), Color(0xFFE8DDF2)],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.rBlack.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }
}