import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/otp_varification_page/controller/otp_controller.dart';
import 'package:grocery101/views/otp_varification_page/data/modal/otp_modal.dart';
import 'package:pinput/pinput.dart';
import '../../../helper/constants/cbutton.dart';
import '../../../helper/constants/colors.dart';
import '../../../helper/constants/image_constants.dart';
import '../../../utils/text_styles.dart';

class OtpVarificationScreen extends StatelessWidget {
  OtpVarificationScreen({Key? key}) : super(key: key);

  final OtpController controller = Get.put(OtpController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OtpController>(
      builder: (_) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  vGap(50),
                  Image.asset(ImageConstants.appLogo,    height: 150,
                    width: getWidth(context)/2,),
                  Text("Verify phone number", style: TextStyles.getSubTital18()),
                  Text(
                    'We have just sent a code to ${controller.args["mobile"]}',
                    style: TextStyles.getSubTita14(),
                  ),
                  vGap(20),
                  _buildPinField(),
                  vGap(30),
                  Center(child: _buildResendRow(controller)),
                  vGap(20),
                  CButton(
                    width: getWidth(context) / 2,
                    onPressed: () async {
                      if (controller.otpController.text.isEmpty) {
                        showGetToustMessage("Please enter OTP");
                      } else {
                        controller.varifyOtp(OtpReq(
                          userId: controller.args["userId"],
                          otp: controller.otpController.text,
                        ));
                      }
                    },
                    text: Text(
                      "Verify OTP",
                      style: TextStyle(
                        color: cWhiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  vGap(100),
                  Text('By signing up you agree to', style: TextStyles.getSubTita14()),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.toNamed(AppRoutes.termsandconditionsScreen);
                        },
                        child: Text(
                          'our terms of service ',
                          style: TextStyles.getSubTita14(color: cOrangeColor),
                        ),
                      ), Text(
                    'and ',
                    style: TextStyles.getSubTita14(color: cBlackColor),
                  ),
                  InkWell(
                    onTap: () {
                                            Get.toNamed(AppRoutes.privacyPolicyScreen);

                    },
                    child: Text(
                      'privacy policy.',
                      style: TextStyles.getSubTita14(color: cOrangeColor),
                    ),
                  )
                    ],
                  ),
                   
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPinField() {
    return Pinput(
      length: 6,
      controller: controller.otpController,
      onCompleted: (pin) {
        final body = OtpReq(
          userId: controller.args['userId'] ??0,
          otp: pin,
        );
        controller.varifyOtp(body);
      },
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(6),
      ],
      defaultPinTheme: PinTheme(
        width: 50,
        height: 50,
        textStyle: TextStyles.getSubTital18(color: cBlackColor),
        decoration: BoxDecoration(
          color: Color(0xffF4F5F7),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      focusedPinTheme: PinTheme(
        width: 50,
        height: 50,
        textStyle: TextStyles.getSubTital18(color: cBlackColor),
        decoration: BoxDecoration(
          color: cWhiteColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: cOrangeColor),
        ),
      ),
      submittedPinTheme: PinTheme(
        width: 50,
        height: 50,
        textStyle: TextStyles.getSubTital18(color: cBlackColor),
        decoration: BoxDecoration(
          color: Color(0xffF4F5F7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildResendRow(OtpController controller) {
    return ValueListenableBuilder<bool>(
      valueListenable: controller.showResendLink,
      builder: (context, show, child) {
        if (!show) {
          return ValueListenableBuilder<int>(
            valueListenable: controller.secondsRemaining,
            builder: (_, sec, __) => Text(
              'After $sec seconds',
              style: TextStyles.getSubTita14(
                color: cRedColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }

        return InkWell(
          onTap: () async {
            controller.showResendLink.value = false;
            await controller.resendOtp();
          },
          child: Text(
            'Resend OTP',
            style: TextStyles.getSubTital18(
              color: cBlackColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        );
      },
    );
  }
}
