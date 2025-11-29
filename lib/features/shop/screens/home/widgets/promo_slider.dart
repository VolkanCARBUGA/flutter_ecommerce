import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/images/rounded_image.dart';
import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
import '../../../controllers/home_controller.dart';

class TPromoSlider extends StatelessWidget {
  const TPromoSlider({
    super.key,
    required this.promoImages,
  });
  final List<String> promoImages;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          
          items: promoImages.map((image) => TRoundedImage(
            imageUrl: image,
            width: double.infinity,
            height: TDeviceUtils.getScreenHeight(context) * 0.2,
          )).toList(),
          options: CarouselOptions(
            
            onPageChanged: (index, _) => controller.updatePageIndicator(index),
            viewportFraction: 1,
            autoPlay: true,
          ),
        ),
        const SizedBox(height: TSizes.spaceBtwItems),
        Obx(()=>  Row(
          mainAxisSize: MainAxisSize.min,
            children: [
              ...List.generate(
                promoImages.length,
                (index) => TCircularContainer(
                  width: TSizes.defaultSpace,
                  height: TSizes.defaultSpace / 6,
                  radius: TSizes.sm,
                  margin: EdgeInsets.only(right: TSizes.spaceBtwItems / 2),
                  backgroundColor: controller.carouselCurrentIndex.value == index ? TColors.accent : TColors.grey,
                ),
              ),
             
            ],
          ),
        ),
      ],
    );
  }
}
