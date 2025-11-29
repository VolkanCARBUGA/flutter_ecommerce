import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../controller/onboarding_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode=THelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      right: TSizes.defaultSpace,
      child: ElevatedButton(onPressed: () {
        OnboardingController.instance.nextPage();
      }, 
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
        backgroundColor: isDarkMode ? TColors.primary : TColors.black,
      ),
      child:  Icon(Iconsax.arrow_right_1, 
      size: TSizes.iconLg,
      color: TColors.white),),
    );
  }
}
