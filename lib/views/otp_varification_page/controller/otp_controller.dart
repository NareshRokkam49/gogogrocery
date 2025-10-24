import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/views/btv_page/screens/btv_screen.dart';
import 'package:grocery101/views/otp_varification_page/data/api/otp_api.dart';
import 'package:grocery101/views/otp_varification_page/data/modal/otp_modal.dart';
import '../../../helper/commons/base_controller.dart';
import '../../../helper/commons/common_model.dart';
import '../../../utils/display_utils.dart';
import '../../login_page/controller/login_controller.dart';
import '../../login_page/data/modal/signin_modal.dart';

class OtpController extends BaseController {
  final TextEditingController otpController = TextEditingController();
  final ValueNotifier<bool> enableResend = ValueNotifier<bool>(false);
  final ValueNotifier<int> secondsRemaining = ValueNotifier<int>(60);
  final ValueNotifier<bool> showResendLink = ValueNotifier<bool>(false);
   
  Timer? _countdownTimer;
  final Map args = Get.arguments ?? {};
  final LoginController loginController = Get.find();

  @override
  void onInit() {
    super.onInit();
    _startCountdown();
  }

  void _startCountdown() {
    showResendLink.value = false;
    secondsRemaining.value = 60;
    enableResend.value = false;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        enableResend.value = true;
        showResendLink.value = true;
        timer.cancel();
      }
    });
  }

  Future<void> varifyOtp(OtpReq body) async {
    updateLoading(value: true);
    update();

    try {
      final user = await OtpApi().otpApi(body);
      updateLoading(value: false);
      update();

      if (user == null) {
        showGetToustMessage("Something went wrong");
      } else if (user is CommonResponseModel) {
        showGetToustMessage(user.message ?? "Unknown error occurred");
      } else if (user is OtpRes) {
                  print(user.toJson());

        if (user.status == 200) {
          final box = GetStorage();
          box.write('userid', user.result?.first.id ?? "");
          box.write('fullName', user.result?.first.fullName ?? "");
          box.write('email', user.result?.first.email ?? "");
          box.write('phoneNumber', user.result?.first.phone ?? "");
          box.write('status', user.result?.first.status ?? "");
          box.write('profileImage', user.result?.first.profileImage ?? "");
          print(user.toJson());
          otpController.clear();
          showGetToustMessage(user.message ?? "");
          update();
          Get.offAll(() => BtvScreen());
        } else {
          showGetToustMessage(user.message ?? "OTP did not match");
        }
      } else {
        showGetToustMessage("Unexpected response");
      }
    } catch (e) {
      updateLoading(value: false);
      update();
      showGetToustMessage("An error occurred: $e");
    }
  }

  Future<void> resendOtp() async {
    _startCountdown();

    await loginController.signinDataApi(
      SigninReq(phone: args["mobile"] ?? ""),
    );
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}
