import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/colors.dart';

TextStyle paymentText() {
  return const TextStyle(fontWeight: FontWeight.w600, fontSize: 12);
}

TextStyle borderTextStyle() {
  return const TextStyle(
      color: cTextColor, fontSize: 12, fontWeight: FontWeight.w500);
}

TextStyle mediumBoldText() => borderTextStyle().copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: cBlackColor,
    );
TextStyle smallBorderText() => borderTextStyle().copyWith(fontSize: 7);

TextStyle profileMenuTextStyle() {
  return TextStyle(
    color: cTextColor,
    fontSize: 18,
  );
}

TextStyle cTextStyle({double? fontSize}) {
  return TextStyle(
      color: cTextColor, fontSize: fontSize ?? 14, fontWeight: FontWeight.w500);
}

TextStyle appBarTextStyle() {
  return const TextStyle(
      color: cBlackColor, fontSize: 15, fontWeight: FontWeight.w600);
}
