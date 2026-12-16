import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = 'elevated',
    this.fontColor,
    this.outlineColor = kPrimary,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final String buttonType; // 'elevated' or 'outlined'
  final Color? fontColor;
  final Color outlineColor;

  @override
  Widget build(BuildContext context) {
    final outlined = buttonType == 'outlined';
    final label = CustomText(
      buttonName,
      weight: FontWeight.bold,
      color: fontColor ?? (outlined ? kPrimary : kWhite),
    );
    final padding = EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h);

    if (outlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          side: BorderSide(color: outlineColor),
        ),
        child: label,
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          padding: padding, backgroundColor: kPrimary),
      child: label,
    );
  }
}
