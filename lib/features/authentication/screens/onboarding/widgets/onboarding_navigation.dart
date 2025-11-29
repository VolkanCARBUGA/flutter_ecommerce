import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/features/authentication/controller/onboarding_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class OnBoardingDotNavigation extends StatelessWidget {
  const OnBoardingDotNavigation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    final controller=OnboardingController.instance;

    return Positioned(
      bottom: TDeviceUtils.getBottomNavigationBarHeight() + 20,
      left: TSizes.defaultSpace,
      child: SmoothPageIndicator(
        controller: controller.pageController, count: 3,
        onDotClicked: (index) {
          controller.dotNavigationClick(index);
        },
        effect: ExpandingDotsEffect(
          activeDotColor: isDarkMode ? TColors.lightGrey : TColors.dark,
          dotHeight: 5
        )
        ),
    );
  }
}
