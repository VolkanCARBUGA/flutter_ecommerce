
import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/common/styles/spacing_styles.dart';
import 'package:flutter_e_commerce/utils/helpers/helper_functions.dart';


import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';

class SuccesScreen extends StatelessWidget {
  const SuccesScreen({super.key
      , required this.image
      , required this.title
      , required this.subtitle
      , required this.onPressed
      });
  final String image,title, subtitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyle.paddingWithAppBarHeight*2,
          child: Column(
            children: [
              Image(image:  AssetImage(
                image,
              ),
              width: THelperFunctions.screenHeight()*0.6,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
               title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: TSizes.spaceBtwItems),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: const Text(TTexts.tContinue),
                ),
              ),
            ],
          ),
          ),
      ),
    );
  }
}