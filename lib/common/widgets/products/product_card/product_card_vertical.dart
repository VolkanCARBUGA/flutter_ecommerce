import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/common/widgets/texts/product_title_text.dart';
import 'package:flutter_e_commerce/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../styles/shadow.dart';
import '../../custom_shapes/containers/rounded_container.dart';
import '../../icons/circular_icon.dart';
import '../../images/rounded_image.dart';
import '../../texts/product_price_text.dart';

class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () {

      },
      child: Container(
        width: TDeviceUtils.getScreenWidth(context) * 0.5,
       // padding: EdgeInsets.all(TSizes.defaultSpace/20),
        decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: isDarkMode ? TColors.darkerGrey : TColors.white,
        ),
      
        child: Column(
          children: [
            TRoundedContainer(
              backgroundColor: isDarkMode ? TColors.dark : TColors.lightGrey,
              child: Stack(
                children: [
                  TRoundedImage(
                    width: TDeviceUtils.getScreenWidth(context) * 0.5,
                    imageUrl: TImages.productImage1,
      
                    applyImageRadius: true,
                  ),
                  Positioned(
                    top: TSizes.spaceBtwItems/2,
                    left: TSizes.spaceBtwItems/2,
      
                    child: TRoundedContainer(
                      radius: TSizes.sm,
                      backgroundColor: TColors.primary.withValues(alpha: 0.8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: TSizes.sm,
                        vertical: TSizes.xs,
                      ),
                      child: Text(
                        "25%",
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.apply(color: TColors.black),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -TSizes.xs,
                    right: -TSizes.xs,
                    child: TCircularIcon(
                      color: TColors.red,
                      onTap: () {},
                      isDarkMode: isDarkMode,
                      icon: Iconsax.heart5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
            Padding(
              padding: EdgeInsets.only(left: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TProductTitleText(text: "Product Name", smallSize: true),
                  SizedBox(height: TSizes.spaceBtwItems / 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Nike Air Max 270",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      const SizedBox(width: TSizes.iconXs),
                      const Icon(
                        Iconsax.verify5,
                        size: TSizes.iconXs,
                        color: TColors.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: TSizes.spaceBtwItems / 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TProductPriceText(price: '35.50',isLarge: true),
                      Container(
                        decoration: BoxDecoration(
                          color: TColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(TSizes.cardRadiusMd),
                            bottomRight: Radius.circular(TSizes.productImageRadius),
                          ),
                        ),
                        child:SizedBox(
                          width: TSizes.iconLg*1.2,
                          height: TSizes.iconLg*1.2,
                          child: Center(
                            child: const Icon(
                              Iconsax.add,
                            
                              color: TColors.white,
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


