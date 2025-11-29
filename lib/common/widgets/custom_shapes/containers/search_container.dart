import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/utils/constants/sizes.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key,
    required this.text,
    required this.icon,
     this.showBackground=true,
     this.showBorder=true,
     this.onTap,
  });
 final String text;
 final IconData icon;
 final bool showBackground,showBorder;
 final VoidCallback? onTap;
 
  @override
  Widget build(BuildContext context) {
    final isDarkMode=THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: TSizes.defaultSpace,
        ),
        child: Container(
          width: TDeviceUtils.getScreenWidth(context),
          padding: EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
            color: showBackground ?isDarkMode ? TColors.dark : TColors.lightGrey : Colors.transparent,
            borderRadius: BorderRadius.circular(
              TSizes.cardRadiusLg,
            ),
            border:showBorder ? Border.all(color: TColors.grey) : null,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: TColors.darkGrey,
                size: TSizes.iconMd,
              ),
              const SizedBox(width: TSizes.spaceBtwItems),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: TColors.darkGrey)
              ),
            ],
          ),
        ),
      ),
    );
  }
}
