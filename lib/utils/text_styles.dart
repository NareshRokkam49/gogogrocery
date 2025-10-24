import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../helper/constants/colors.dart';

class TextStyles {
  static getSubTital18(
      {double? fontSize, FontWeight? fontWeight, Color? color}) {
    return getBaseStyle(
        fontSize ?? 18, fontWeight ?? FontWeight.w500, color ?? cBlackColor);
  }

  static getSubTital16(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      String? fontFamily}) {
    return getBaseStyle(
        fontSize ?? 16, fontWeight ?? FontWeight.normal, color ?? cBlackColor);
  }

  static getSubTita12(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      String? fontFamily}) {
    return getBaseStyle(
        fontSize ?? 12, fontWeight ?? FontWeight.w400, color ?? cBlackColor);
  }

  static getSubTita14(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      String? fontFamily}) {
    return getBaseStyle(
        fontSize ?? 14, fontWeight ?? FontWeight.w400, color ?? cBlackColor);
  }

  static getSubTital10(
      {double? fontSize,
      FontWeight? fontWeight,
      Color? color,
      String? fontFamily}) {
    return getBaseStyle(
        fontSize ?? 10, fontWeight ?? FontWeight.w400, color ?? cBlackColor);
  }

  static getHeadline20(
      {double? fontSize, FontWeight? fontWeight, Color? color}) {
    return getBaseStyle(
        fontSize ?? 20, fontWeight ?? FontWeight.normal, color ?? cBlackColor);
  }

  static getHeadline28(
      {double? fontSize, FontWeight? fontWeight, Color? textColor}) {
    return getBaseStyle(fontSize ?? 28, fontWeight ?? FontWeight.w600,
        textColor ?? cBlackColor);
  }

  static getHeadline24(
      {double? fontSize, FontWeight? fontWeight, Color? color}) {
    return getBaseStyle(
        fontSize ?? 24, fontWeight ?? FontWeight.w700, color ?? cBlackColor);
  }

  static getHeadline30(
      {double? fontSize, FontWeight? fontWeight, Color? color}) {
    return getBaseStyle(
        fontSize ?? 30, fontWeight ?? FontWeight.w600, color ?? cBlackColor);
  }

  static TextStyle getBaseStyle(
      double fontSize, FontWeight fontWeight, Color color) {
    return GoogleFonts.openSans(
        fontSize: fontSize, fontWeight: fontWeight, color: color);
  }
}
