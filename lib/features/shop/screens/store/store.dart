import 'package:flutter/material.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/cart/cart_menu_icon.dart';
import '../../../../utils/constants/colors.dart';

class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        title: Text("Store"),
        actions: [
          TCartCounterIcon(iconColor: TColors.grey, onPressed: () {}),
        ],
      ),
      body: Center(
        child: Text("Shop Store Screen"),
      ),
    );
  }
}