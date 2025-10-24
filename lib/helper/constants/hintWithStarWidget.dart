import 'package:flutter/material.dart';

class HintWithStarWidget extends StatelessWidget {
  final String? text;
  final double? fontSize;
  HintWithStarWidget({Key? key, this.text, this.fontSize}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text ?? "",
          style: TextStyle(
            fontSize: fontSize ?? 18,
          ),
        ),
        Text(
          " *",
          style: TextStyle(color: Colors.red),
        ),
      ],
    );
  }
}
