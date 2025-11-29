import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/navigation_menu.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../password_configuration/forgot_password.dart';
import '../../signup/signup.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({
    super.key,
    required this.isDarkMode,
  });

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: TSizes.spaceBtwSections,
        ),
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: TTexts.tEmail,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    TSizes.borderRadiusMd,
                  ),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwInputFields),
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: TTexts.tPassword,
                suffixIcon: Icon(Iconsax.eye_slash),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    TSizes.borderRadiusMd,
                  ),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwInputFields / 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text(TTexts.tRememberMe),
                  ],
                ),
                const Spacer(),
                TextButton(
                  onPressed: (){
                    debugPrint("Forgot Password Pressed");
                    Get.to(()=>const ForgotPassword());
                  } ,
                 
                  child: const Text(TTexts.tForgetPassword),
                ),
              ],
            ),
            const SizedBox(height: TSizes.spaceBtwSections),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: TSizes.buttonHeight,
                  ),
                  backgroundColor: isDarkMode
                      ? TColors.white
                      : TColors.dashboardAppbarBackground,
                ),
                onPressed: () =>Get.to( () => const NavigationMenu()),
                child: Text(TTexts.tLogin.toUpperCase()),
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Get.to(() => const SignupScreen());
                },
                child: Text(TTexts.tCreateNewAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}