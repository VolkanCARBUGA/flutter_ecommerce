import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/features/authentication/controller/onboarding_controller.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller=OnboardingController.instance;
    return Positioned(
     top:TDeviceUtils.getAppBarHeight(),
     right:TSizes.defaultSpace ,
     
     child: TextButton(onPressed: () {
      controller.skipPage();
       
     }, child: Text(TTexts.skip)),
    );
  }
}