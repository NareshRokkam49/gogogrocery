import 'package:get/get.dart';
import 'package:grocery101/views/otp_varification_page/controller/otp_controller.dart';

class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OtpController());
  }
}
