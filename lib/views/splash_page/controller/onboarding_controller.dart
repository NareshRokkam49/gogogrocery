import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/routes/app_routes.dart';

class OnboardingController extends BaseController {
  final RxInt currentPage = 0.obs;
  final PageController pageController = PageController();

  void updatePage(int index) {
    currentPage.value = index;
  }

  void goToLoginScreen() {
    Get.offAllNamed(AppRoutes.loginScreen);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
