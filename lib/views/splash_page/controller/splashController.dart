import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../helper/commons/base_controller.dart';
import '../../../../../routes/app_routes.dart';
import '../../btv_page/screens/btv_screen.dart';

class SplashController extends BaseController {
  checkLogin() async {
    final box = GetStorage();
    final userid = box.read('userid');

    print(userid);

    if (userid != null
        ) {
        Get.offAll(BtvScreen());
    } else {
      Get.toNamed(AppRoutes.onboardingScreen);
    }
  }
}
