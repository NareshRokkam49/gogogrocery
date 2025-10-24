import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/cTextformfeild.dart';
import 'package:grocery101/helper/constants/cbutton.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/views/login_page/data/modal/signin_modal.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: WillPopScope(
          onWillPop: () async {
            final now = DateTime.now();
            if (controller.lastPressTime == null ||
                now.difference(controller.lastPressTime!) >
                    Duration(seconds: 2)) {
              controller.lastPressTime = now;
              showGetToustMessage('Press back again to exit');
              return false;
            }
            exit(0);
          },
          child: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  vGap(50),
                  Image.asset(
                    ImageConstants.appLogo,
                    height: 150,
                    width: getWidth(context)/2,
                  ),
                  Center(
                    child: Text(
                      'Welcome to GoGoGrocery101',
                      style: TextStyles.getHeadline20(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  vGap(32),
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text:
                            'We aim to deliver health foods in your\nneighbourhood Gas Stations, Convenience Stores.\nOr ',
                        style: TextStyles.getSubTital16(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                        children: [
                          TextSpan(
                            text: 'Create new account',
                            style: TextStyles.getSubTital16(
                              fontSize: 14,
                              color: cOrangeColor,
                              fontWeight: FontWeight.bold,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(AppRoutes.signupScreen);
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                  vGap(40),
                  CTextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: controller.mobileNumberController,
                    hintText: 'Email Id or Phone number',
                    hintstyle: TextStyle(fontSize: 15, color: cHintColor),
                    fillcolor: cFeildFillColor,
                  ),
                  vGap(40),
                  CButton(
                      width: getWidth(context),
                      onPressed: () async {
                        if (controller.mobileNumberController.text.isEmpty) {
                          showGetToustMessage("Please enter mobile number");
                        } else {
                          await controller.signinDataApi(SigninReq(
                              phone: controller.mobileNumberController.text));
                        }
                      },
                      text: Text(
                        "Sign In",
                        style: TextStyle(
                            color: cWhiteColor, fontWeight: FontWeight.bold),
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
