import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/views/login_page/data/api/signin_api.dart';
import 'package:grocery101/views/login_page/data/modal/signin_modal.dart';

import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class LoginController extends BaseController {
  final TextEditingController mobileNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  DateTime? lastPressTime;
  FocusNode mobileFocusNode = FocusNode();

SigninApi signinApi=SigninApi();
SigninRes?signinRes;
  Future<void> signinDataApi(SigninReq body) async {
    try {
      updateLoading(value: true);
      var data = await signinApi.signinApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is SigninRes) {
        signinRes = data;
        if (signinRes?.status == 200) {
              Get.toNamed(AppRoutes.otpVerifyScreen,arguments:{
                "mobile":mobileNumberController.text,
                "userId":signinRes?.result?.userId??""
              });
              mobileNumberController.clear();
         
          showGetToustMessage(signinRes?.message ?? "");
      
        } else {
          showGetToustMessage(signinRes?.message ?? "");
        }

        update();
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }
@override
  void onInit() {
    // checkAndRequestPermissions();
    super.onInit();
   
  }
}
