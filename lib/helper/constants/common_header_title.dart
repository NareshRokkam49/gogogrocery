import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/colors.dart';

class CommonHeaderTitle extends StatelessWidget {
  final String title;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  final Color? decorationColor;

  CommonHeaderTitle({
    super.key,
    required this.title,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.maxLines,
    this.textAlign,
    this.decoration,
    this.decorationColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        overflow: TextOverflow.ellipsis,
        decoration: decoration,
        decorationColor: decorationColor ?? cBlueColor,
        color: color ?? cBlackColor,
        fontSize: fontSize,
        fontFamily: 'Roboto',
        fontWeight: fontWeight ?? FontWeight.w700,
      ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      textAlign: textAlign,
    );
  }
}
