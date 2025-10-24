import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/utils/display_utils.dart';
import '../../../../../helper/constants/image_constants.dart';
import '../controller/splashController.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Get.put(SplashController()).checkLogin();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Image.asset(ImageConstants.appLogo,
                width: getWidth(context) / 1.5, height: getHeight(context))));
  }
}
