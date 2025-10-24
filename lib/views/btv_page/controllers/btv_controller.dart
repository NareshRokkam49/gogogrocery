import 'package:get/get.dart';

import '../../../helper/commons/base_controller.dart';

class BtvController extends BaseController {
  var selectedIndex = 0.obs;

  /// Called when a tab in the bottom navigation is tapped.
  void changeTab(int index) {
    selectedIndex.value = index;

    switch (index) {
      case 0:
        // Add any logic for Home tab
        break;
      case 1:
        // Add any logic for Stores tab
        break;
      case 2:
        // Add any logic for Offers tab
        break;
      case 3:
        // Add any logic for History tab
        break;
    }
  }

  /// Forcefully navigates to the Home screen and resets the tab index.
  void goToHomeScreen() {
    selectedIndex.value = 0;
    Get.offAllNamed('/home');
  }
}
