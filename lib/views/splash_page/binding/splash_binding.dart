import 'package:get/get.dart';
import 'package:grocery101/views/splash_page/controller/splashController.dart';

class SplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}
