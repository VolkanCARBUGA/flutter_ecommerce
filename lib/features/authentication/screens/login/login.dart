import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/common/styles/spacing_styles.dart';


import 'package:flutter_e_commerce/utils/helpers/helper_functions.dart';


import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import 'widgets/login_form.dart';
import 'widgets/login_header.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              TLoginHeader(isDarkMode: isDarkMode),
              TLoginForm(isDarkMode: isDarkMode),
              TFormDivider(isDarkMode: isDarkMode, dividerText: TTexts.tSignInWith),
              const SizedBox(height: TSizes.spaceBtwSections),
              TSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}








