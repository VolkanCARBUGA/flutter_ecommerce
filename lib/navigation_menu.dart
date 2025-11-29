import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/features/shop/screens/home/home.dart';
import 'package:flutter_e_commerce/features/shop/screens/store/store.dart';
import 'package:flutter_e_commerce/utils/constants/colors.dart';
import 'package:flutter_e_commerce/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final isDarkMode=THelperFunctions.isDarkMode(context);

    return Scaffold(
      bottomNavigationBar: Obx(
        ()=> NavigationBar(
          indicatorShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          selectedIndex: controller.selectedIndex.value,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          height: 80,
         
          backgroundColor: isDarkMode ? TColors.black : TColors.white,
          indicatorColor: isDarkMode ? TColors.white.withValues(alpha: 0.1) : TColors.black.withValues(alpha: 0.1),
          onDestinationSelected: (value) {
            controller.changeIndex(value);
            
          },
          destinations: [
          NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
          NavigationDestination(icon: Icon(Icons.shopping_cart), label: "Shop"),
          NavigationDestination(icon: Icon(Iconsax.heart), label: "Wishlist"),
          NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
        ]),
      ),
      body: Obx(()=> controller.pages[controller.selectedIndex.value]),
    );
  }
}
class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final List<Widget> pages = [
    Home(), // Home Page
    Store(), // Shop Page
    Container(
      color: Colors.blue,
    ), // Wishlist Page
    Container(
      color: Colors.yellow,
    ), // Profile Page
  ];

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
  
}