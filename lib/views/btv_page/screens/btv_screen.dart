import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:grocery101/helper/constants/cappbar.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';

import 'package:grocery101/views/food_page/controller/food_controller.dart';
import 'package:grocery101/views/food_page/screens/food_screen.dart';
import 'package:grocery101/views/home_page/controllers/home_controller.dart';
import 'package:grocery101/views/home_page/data/modal/home_modal.dart';
import 'package:grocery101/views/my_orders_page/screen/my_orders_screen.dart';
import 'package:grocery101/views/store_page/controller/store_controller.dart';
import 'package:grocery101/views/store_page/screens/store_screen.dart';
import 'package:grocery101/views/subcribe_page/conroller/subcribe_controller.dart';
import 'package:grocery101/views/subcribe_page/screen/subcribe_plan_screen.dart';
import '../controllers/btv_controller.dart';
import '../../home_page/screens/home_screen.dart';

class BtvScreen extends StatefulWidget {
  final int initialTab;
  BtvScreen({Key? key, this.initialTab = 0}) : super(key: key);

  @override
  _BtvScreenState createState() => _BtvScreenState();
}

class _BtvScreenState extends State<BtvScreen> {
  final BtvController controller = Get.put(BtvController());
  int userId = GetStorage().read("userid") ?? 0;
  DateTime? lastPressTime;

  final List<Widget> _screens = [
    HomeScreen(),
    FoodScreen(),
    SubscribePlansScreen(),
    StoreScreen(),
    MyOrdersScreen(),
  ];

  @override
  void initState() {
    super.initState();
    controller.changeTab(widget.initialTab);
    changePage(widget.initialTab);
  }

  Future<void> changePage(int index) async {
    if (index < 0 || index >= _screens.length) return;

    controller.changeTab(index);

    switch (index) {
      case 0:
        final hController = Get.find<HomeController>();
        await hController.homeListApi(HomeReq(userId: userId.toString()));
        break;

      case 1:
        final foodController = Get.find<FoodController>();
        await foodController.fetchCategoryProducts();
        break;

      case 2:
        if (!Get.isRegistered<SubcribeController>()) {
          Get.put(SubcribeController());
        }
        final sController = Get.find<SubcribeController>();
        await sController.subcribePlanDataApi();
        break;

      case 3:
        if (!Get.isRegistered<StoreController>()) {
          Get.put(StoreController());
        }
        final storeController = Get.find<StoreController>();
        await storeController.storeListDataApi();
        break;

      case 4:
        // Add MyOrdersScreen-specific API if required
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => WillPopScope(
          onWillPop: () async {
            if (controller.selectedIndex.value == 0) {
              final now = DateTime.now();
              if (lastPressTime == null ||
                  now.difference(lastPressTime!) > const Duration(seconds: 2)) {
                lastPressTime = now;
                showGetToustMessage('Press back again to exit');
                return false;
              }
              exit(0);
            }
            controller.changeTab(0);
            return false;
          },
          child: Scaffold(
            appBar: CappBar(),
            body: _screens[controller.selectedIndex.value],
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: cWhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 6,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(ImageConstants.homeIconSvg, ' Home ', 0),
                  _navItem(ImageConstants.foodIconSvg, ' Food ', 1),
                  _navItem(ImageConstants.subcribeIconSvg, 'Subscribe', 2),
                  _navItem(ImageConstants.subcribeIconSvg, ' Store ', 3),
                  _navItem(ImageConstants.contectIconSvg, 'My order', 4),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _navItem(String image, String label, int index) {
    final isSelected = controller.selectedIndex.value == index;
    return InkWell(
      onTap: () => changePage(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(image, height: isSelected ? 25 : 23),
          vGap(5),
          Text(
            label,
            style: TextStyles.getSubTital16(
              fontSize: isSelected ? 16 : 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? cBlackColor : cGreyColor,
            ),
          ),
          vGap(10),
        ],
      ),
    );
  }
}
