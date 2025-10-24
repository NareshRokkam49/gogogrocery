import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/common_header_title.dart';

import '../../utils/display_utils.dart';

class CButton extends StatefulWidget {
  final Color? buttonColor;
  final Gradient? gradient;
  final String title;
  final bool isOutlineButton;
  final Color? borderColor;
  final Function? onPressed;
  final Color? fontColor;
  final FontWeight? fontWeight;
  final double? height;
  final double? fontSize;
  final double? width;
  final Color? outlinedBgColor;
  final EdgeInsetsGeometry? padding;

  const CButton({
    super.key,
    this.buttonColor,
    this.gradient,
    required this.title,
    this.isOutlineButton = false,
    this.borderColor,
    required this.onPressed,
    this.fontColor,
    this.fontWeight,
    this.height,
    this.fontSize,
    this.width,
    this.outlinedBgColor,
    this.padding,
  });

  @override
  _CButtonState createState() => _CButtonState();
}

class _CButtonState extends State<CButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height ?? 46,
      width: widget.width,
      child: widget.isOutlineButton
          ? OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(35, 35),
                backgroundColor: widget.outlinedBgColor ?? Colors.transparent,
                padding: widget.padding ?? EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: BorderSide(
                  color: widget.borderColor ?? cBgColor,
                  width: 1,
                ),
              ),
              onPressed: widget.onPressed as void Function()? ??
                  null, // Ensure null check for onPressed
              child: CommonHeaderTitle(
                title: widget.title,
                color: widget.fontColor ?? cNormalGreenColor,
              ),
            )
          : Container(
              decoration: BoxDecoration(
                gradient: widget.gradient,
                color: widget.gradient == null
                    ? widget.buttonColor ?? cBlueColor
                    : null,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  padding: widget.padding ??
                      const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: Size(
                      widget.width ?? getWidth(context), widget.height ?? 46),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: widget.onPressed as void Function()? ??
                    null, // Ensure null check for onPressed
                child: CommonHeaderTitle(
                  title: widget.title,
                  color: widget.fontColor ?? cWhiteColor,
                  fontWeight: widget.fontWeight,
                  fontSize: widget.fontSize,
                ),
              ),
            ),
    );
  }
}
