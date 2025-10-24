import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';

import '../../utils/display_utils.dart';

Future<void> willpopAlert(BuildContext context) async {
  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: cWhiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Are you sure you want to exit?',
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                  hGap(10),
                  InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(
                        ImageConstants.canceliconSvg,
                        height: 25,
                      )),
                  hGap(10),
                  InkWell(
                    onTap: () async {
                      await SystemChannels.platform
                          .invokeMethod('SystemNavigator.pop');
                    },
                    child: SvgPicture.asset(
                      ImageConstants.rightIconSvg,
                      height: 25,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
