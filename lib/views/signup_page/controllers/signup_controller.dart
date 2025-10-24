import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/views/signup_page/data/api/signup_api.dart';
import 'package:grocery101/views/signup_page/data/modal/signup_modal.dart';
import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class SignupController extends BaseController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  DateTime? lastPressTime;
  FocusNode mobileFocusNode = FocusNode();
  SignupApi signupApi = SignupApi();
  SignupRes? signupRes;

  Future<void> signupDataApi(SignupReq body) async {
    try {
      updateLoading(value: true);
      var data = await signupApi.signupApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is SignupRes) {
        signupRes = data;
        if (signupRes?.status == 200) {
              Get.back();
              emailController.clear();
              mobileController.clear();
              fullnameController.clear();
          showGetToustMessage(signupRes?.message ?? "");
      
        } else {
          showGetToustMessage(signupRes?.message ?? "");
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
}



