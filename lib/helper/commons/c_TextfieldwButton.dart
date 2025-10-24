import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/display_utils.dart';
import '../constants/colors.dart';

cTextfieldwButton({
  required TextEditingController controller,
  required String bText,
  required String? hintText,
  required VoidCallback onpressed,
  final TextStyle? hintStyle,
  final TextStyle? style,
  TextInputType? keyboardType,
  final List<TextInputFormatter>? inputFormatters,
  Color? bColor,
  final String? Function(String?)? validator,
}) {
  return TextFormField(
    validator: validator,
    keyboardType: keyboardType,
    controller: controller,
    inputFormatters: inputFormatters,
    style: style,
    decoration: InputDecoration(
      fillColor: cWhiteColor,
      filled: true,
      suffix: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 1,
            color: cBlackColor,
          ),
          hGap(3),
          InkWell(
            onTap: onpressed,
            child: Text(
              bText,
              style: GoogleFonts.roboto(color: cBlackColor, fontSize: 10),
            ),
          ),
        ],
      ),
      hintText: hintText,
      hintStyle: hintStyle ??
          GoogleFonts.roboto(
            fontSize: 15,
            color: cGreyColor,
          ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide:
            BorderSide(color: bColor ?? cBlackColor.withValues(alpha: .7)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide:
            BorderSide(color: bColor ?? cBlackColor.withValues(alpha: .7)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide:
            BorderSide(color: bColor ?? cBlackColor.withValues(alpha: .7)),
      ),
    ),
  );
}
