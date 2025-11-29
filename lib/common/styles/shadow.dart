import 'package:flutter/material.dart';
import 'package:flutter_e_commerce/utils/constants/colors.dart';

class TShadowStyle {
  static final BoxShadow verticalProductShadow = BoxShadow(
    color: TColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 10),
  );
  static final BoxShadow horizontalProductShadow = BoxShadow(
    color: TColors.darkGrey.withValues(alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(10, 0),
  );
}