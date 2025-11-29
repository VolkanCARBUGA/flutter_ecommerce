import 'package:flutter/material.dart';

class TSectionHeading extends StatelessWidget {
  const TSectionHeading({
    super.key,
    required this.text,
    required this.onPressed,
     this.buttonText="View All",
    this.showActionButton = true,
    this.textColor
  });
  final String text;
  final void Function()? onPressed;
  final String buttonText;
  final bool showActionButton;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: Theme.of(context).textTheme.headlineSmall),
        if(showActionButton)
          TextButton(
            onPressed: onPressed,
            child: Text(
              buttonText,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: textColor),
            ),
          ),
      ],
    );
  }
}
