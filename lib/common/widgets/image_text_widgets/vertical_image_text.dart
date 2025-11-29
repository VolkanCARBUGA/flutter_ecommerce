import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';

class TVerticalImageText extends StatelessWidget {
  const TVerticalImageText({
    super.key,
    required this.index,
    required this.image,
    required this.title,
    required this.textColor,
    required this.backgroundColor,
    required this.onTap,
  });
  final int index;
  final String image, title;
  final Color textColor, backgroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    // Dinamik boyutlar: küçük ekranlarda küçül, geniş ekranlarda biraz büyü
    final double circleSize = (screenWidth * 0.11).clamp(42.0, 54.0);
    final double labelMaxWidth = (screenWidth * 0.22).clamp(72.0, 120.0);
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: circleSize,
          height: circleSize,
          padding: EdgeInsets.all(TSizes.cardElevation),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Image(
              image: AssetImage(image),
              fit: BoxFit.contain,
              height: TSizes.iconLg,
              width: TSizes.iconLg,
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            width: labelMaxWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: Text(
                title,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: textColor,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
