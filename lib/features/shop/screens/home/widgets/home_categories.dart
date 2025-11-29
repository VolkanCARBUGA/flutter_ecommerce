import 'package:flutter/material.dart';

import '../../../../../common/widgets/image_text_widgets/vertical_image_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/device/device_utility.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: TDeviceUtils.getScreenHeight(context)*0.08,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
        
          return  TVerticalImageText(
            index: index,
            image: TImages.sportIcon,
            title: "Category $index",
            textColor: TColors.white,
            backgroundColor: TColors.white,
            onTap: () {},
          );
        },
      ),
    );
  }
}


