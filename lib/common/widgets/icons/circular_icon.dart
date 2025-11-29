import 'package:flutter/material.dart';


import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class TCircularIcon extends StatelessWidget {
  const TCircularIcon({
    super.key,
    required this.isDarkMode,
    this.width,
    this.height,
    this.size = TSizes.lg,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onTap,
  });

  final bool isDarkMode;
  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color:backgroundColor!=null? isDarkMode
            ? TColors.black.withValues(alpha: 0.9)
            : TColors.white.withValues(alpha: 0.9):backgroundColor,
        borderRadius: BorderRadius.circular(TSizes.productImageRadius),
      ),
      child: IconButton(
        onPressed: onTap,
        icon: Icon(icon, color: color, size: size),
      ),
    );
  }
}
