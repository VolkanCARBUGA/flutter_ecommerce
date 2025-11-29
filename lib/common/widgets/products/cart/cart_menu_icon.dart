import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

class TCartCounterIcon extends StatelessWidget {
  const TCartCounterIcon({
    super.key, this.onPressed,required this.iconColor,
  });
  final VoidCallback? onPressed;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Icon(
            Iconsax.shopping_bag,
            color:iconColor,
            size: TSizes.iconLg,
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          child: Container(
            width: TSizes.iconSm,
            height: TSizes.iconSm,
    
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: TColors.error,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Text(
                "1",
                style: Theme.of(context).textTheme.bodyLarge?.apply(color: TColors.white,fontSizeFactor: 0.8),
                textAlign: TextAlign.center,
              ),
            )
          ),
        ),
      ],
    );
  }
}
