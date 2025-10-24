import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/views/home_page/controllers/home_controller.dart';
import 'package:grocery101/views/home_page/data/modal/home_modal.dart';

import '../../utils/display_utils.dart'; // hGap function

class CappBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onMenuTap;
  final VoidCallback? onWalletTap;
  final VoidCallback? onCartTap;

  const CappBar({
    Key? key,
    this.onMenuTap,
    this.onWalletTap,
    this.onCartTap,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      
      title: Image.asset(ImageConstants.appLogo, height: 60),
      centerTitle: true,
      backgroundColor: cBgColor,
      toolbarHeight: 85,
      elevation: 0,
      leadingWidth: 50,
      leading: SizedBox(
        height: 20,
        width: 50,
        child: InkWell(
          onTap: () async{
              int userId = GetStorage().read("userid") ?? 0;

                final hController = Get.find<HomeController>();

            Get.toNamed(AppRoutes.myAccountScreen)!.then((v){
         hController.homeListApi(HomeReq(userId: userId.toString()));

            });

          },
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SvgPicture.asset(ImageConstants.menuIconSvg,),
          ),
        ),
      ),
      actions: [
        InkWell(
          onTap:() {
             Get.toNamed(AppRoutes.subscriptionHistoryScreen);
          },
          child: SvgPicture.asset(ImageConstants.welletIconSvg),
        ),
        hGap(15),
        InkWell(
          onTap: onCartTap,
          child: SvgPicture.asset(
            ImageConstants.cartIconSvg,
            colorFilter:  ColorFilter.mode(cBlackColor, BlendMode.srcIn),
          ),
        ),
        hGap(15),
      ],
    );
  }
}
