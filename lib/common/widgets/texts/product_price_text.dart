import 'package:flutter/material.dart';

class TProductPriceText extends StatelessWidget {
  const TProductPriceText({
    super.key,
    this.currencySymbol = '\$',
    required this.price,
    this.lineThrough = false,
    this.maxLines = 1,
    this.isLarge = false,
  });
  final String currencySymbol, price;
  final bool lineThrough;
  final int maxLines;
  final bool isLarge;

  @override
  Widget build(BuildContext context) {
    return Text(
     currencySymbol + price,
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
      style: isLarge
          ? Theme.of(context).textTheme.headlineMedium!.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
            )
          : Theme.of(context).textTheme.titleLarge?.apply(
              decoration: lineThrough ? TextDecoration.lineThrough : null,
            ),
    );
  }
}
