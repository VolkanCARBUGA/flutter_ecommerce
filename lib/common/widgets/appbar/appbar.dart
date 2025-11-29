import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/utils/constants/sizes.dart';
import 'package:flutter_e_commerce/utils/device/device_utility.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TAppBar({super.key, this.title,  this.showBackArrow=true, this.leadingIcon, this.actions, this.onLeadingIconPressed});
  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? actions;
  final VoidCallback? onLeadingIconPressed;

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: EdgeInsets.symmetric(horizontal: TSizes.md ),
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: showBackArrow 
          ? IconButton(
              icon: const Icon(Iconsax.arrow_left),
              onPressed: () => Get.back(),
            )
          : (leadingIcon != null 
              ? IconButton(
                  icon: Icon(leadingIcon!),
                  onPressed: onLeadingIconPressed,
                )
              : null),
        title: title,
        actions: actions,

      ),
    );
  }
  
  @override
  
  Size get preferredSize =>  Size.fromHeight(TDeviceUtils.getAppBarHeight());
}