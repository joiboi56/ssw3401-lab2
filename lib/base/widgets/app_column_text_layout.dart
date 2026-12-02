import 'package:flutter/material.dart';
import 'package:ssw3401_lab2/base/res/styles/app_styles.dart';

class AppColumnTextLayout extends StatelessWidget {
  final String topText;
  final String bottomText;
  final CrossAxisAlignment alignment;
  final bool? isColor;

  const AppColumnTextLayout({
    super.key,
    required this.topText,
    required this.bottomText,
    required this.alignment,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          topText,
          style: isColor == null
              ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
              : AppStyles.headLineStyle3,
        ),
        const SizedBox(height: 5),
        Text(
          bottomText,
          style: isColor == null
              ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
              : AppStyles.headLineStyle4,
        ),
      ],
    );
  }
}