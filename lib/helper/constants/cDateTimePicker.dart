import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:intl/intl.dart';

import '../../utils/display_utils.dart';
import '../../utils/text_styles.dart';

class CDatePickerField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String starLableText;
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final FormFieldValidator<String>? validator;

  const CDatePickerField({
    Key? key,
    required this.controller,
    required this.hintText,
    required this.starLableText,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          starLableText,
          style: TextStyles.getSubTita14(
              fontWeight: FontWeight.bold, color: cBlackColor),
        ),
        vGap(5),
        TextFormField(
          readOnly: true,
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: cGreyColor, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: cGreyColor, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: cGreyColor, width: 1),
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: cWhiteColor,
            suffixIcon: Icon(Icons.calendar_month_outlined,
                size: 20, color: cBlackColor),
          ),
          validator: validator,
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: initialDate,
                firstDate: firstDate,
                lastDate: lastDate);
            if (pickedDate != null) {
              String formattedDate =
                  DateFormat('dd-MM-yyyy').format(pickedDate);
              controller.text = formattedDate;
            }
          },
        ),
      ],
    );
  }
}
