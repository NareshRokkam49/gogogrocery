import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/my_account_page/controllers/my_account_controller.dart';
import 'package:grocery101/views/my_account_page/data/modals/userid_req.dart';
import '../../../helper/constants/colors.dart';

class MyAccountScreen extends StatelessWidget {
  MyAccountScreen({super.key});
  final MyAccountController controller = Get.put(MyAccountController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyAccountController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: cBgColor,
            title: Text(
              'My Account',
              style: TextStyles.getSubTital18(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            ),
          ),
          body: controller.loading
              ? Container()
              : Container(
                  child: Column(
                    children: [
                      // ─── Profile Header ──────────────────────────────────────────────────
                      Container(
                        width: getWidth(context),
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Column(
                              children: [
                                vGap(10),
                                InkWell(
                                  onTap: () {
                                    final imageUrl = controller
                                        .myProfileRes?.result?.first.image;
                                    if (imageUrl != null &&
                                        imageUrl.isNotEmpty) {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return Dialog(
                                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),

                                            backgroundColor: cBlackColor,
                                            insetPadding: EdgeInsets.zero,
                                            child: Stack(
                                              children: [
                                                Center(
                                                  child: CachedNetworkImage(
                                                    imageUrl: imageUrl,
                                                    fit: BoxFit.contain,
                                                    placeholder: (context,
                                                            url) =>
                                                        const CupertinoActivityIndicator(),
                                                    errorWidget: (context, url,
                                                            error) =>
                                                        const Icon(Icons.error,
                                                            color: cWhiteColor),
                                                  ),
                                                ),
                                                Positioned(
                                                  top: 40,
                                                  right: 20,
                                                  child: IconButton(
                                                    icon: const Icon(
                                                        Icons.close,
                                                        color: cWhiteColor,
                                                        size: 30),
                                                    onPressed: () => Get.back(),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      showGetToustMessage("No image available");
                                    }
                                  },
                                  child: CircleAvatar(
                                    backgroundColor: cGreyColorLignt,
                                    radius: 50,
                                    child: controller.myProfileRes?.result
                                                    ?.first.image !=
                                                null &&
                                            controller.myProfileRes!.result!
                                                .first.image!.isNotEmpty
                                        ? ClipOval(
                                            child: CachedNetworkImage(
                                              imageUrl: controller.myProfileRes!
                                                  .result!.first.image!,
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) =>
                                                  const CupertinoActivityIndicator(),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      const Icon(
                                                Icons.person,
                                                size: 40,
                                                color: cGreyColor,
                                              ),
                                            ),
                                          )
                                        : const Icon(
                                            Icons.person,
                                            size: 40,
                                            color: cGreyColor,
                                          ),
                                  ),
                                ),
                                vGap(10),
                                Text(
                                  controller.myProfileRes?.result?.first
                                          .fullName?.capitalize ??
                                      "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  controller
                                          .myProfileRes?.result?.first.email ??
                                      "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                vGap(5),
                                Text(
                                  'View Details',
                                  style: TextStyle(
                                    color: Colors.deepOrange,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            // ─── Positioned Edit Icon ────────────────────────────────────
                            // We want the edit icon to sit at the top‐right corner of the avatar.
                            Positioned(
                              top: 12,
                              right: 16,
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(AppRoutes.editProfileScreen,
                                          arguments: controller.myProfileRes)!
                                      .then((v) {
                                    int userId = GetStorage().read("userid");
                                    controller.myProfileApi(
                                        UserIdReq(userId: userId.toString()));
                                  });
                                },
                                child: SvgPicture.asset(
                                  ImageConstants.editIconSvg,
                                  height: 25,
                                  width: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      vGap(20),

                      // ─── Rest of the ListTiles ───────────────────────────────────────
                      Expanded(
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: Card(
                              elevation: 2,
                              color: cWhiteColor,
                              child: Column(
                                children: [
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.onlineIconPng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Online Ordering Help"),
                                    trailing: const Icon(Icons.chevron_right),
                                    onTap: () {},
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.aboutIconPng,
                                      color: cBlackColor,
                                      height: 45,
                                    ),
                                    title: Text("About Us"),
                                    trailing: const Icon(Icons.chevron_right),
                                    onTap: () {
                                      Get.toNamed(AppRoutes.aboutsScreen);
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.termsIconPng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Terms and Conditions"),
                                    trailing: Icon(Icons.chevron_right),
                                    onTap: () {
                                      Get.toNamed(
                                          AppRoutes.termsandconditionsScreen);
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.privacyIconPng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Privacy Policy"),
                                    trailing: Icon(Icons.chevron_right),
                                    onTap: () {
                                      Get.toNamed(
                                          AppRoutes.privacyPolicyScreen);
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.refundPolicyPng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Refund Policy"),
                                    trailing: Icon(Icons.chevron_right),
                                    onTap: () {
                                      Get.toNamed(AppRoutes.refundPolicyScreen);
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.ratePlayStorePng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Rate us on Play Store"),
                                    trailing: Icon(Icons.chevron_right),
                                    onTap: () {
                                      // Handle play store redirect
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.contectIconPng,
                                      height: 45,
                                      color: cBlackColor,
                                    ),
                                    title: Text("Contacts"),
                                    trailing: Icon(Icons.chevron_right),
                                    onTap: () {
                                      Get.toNamed(AppRoutes.contectUsScreen);
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: Image.asset(
                                      ImageConstants.logout,
                                      color: cBlackColor,
                                      height: 45,
                                    ),
                                    title: Text("Log out"),
                                    trailing: Icon(
                                      Icons.chevron_right,
                                      color: cBlackColor,
                                    ),
                                    onTap: () {
                                      showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          backgroundColor: cWhiteColor,
                                          title: Text(
                                            'Log out',
                                            style: TextStyles.getHeadline20(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          content: Text(
                                            'Are you sure you want to log out?',
                                            style: TextStyles.getSubTital16(),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Get.back(),
                                              child: Text('No'),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                final getStorage = GetStorage();
                                                await getStorage.erase();
                                                Get.offAllNamed(
                                                    AppRoutes.loginScreen);
                                              },
                                              child: Text('Yes'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  Divider(),
                                  ListTile(
                                    splashColor: Colors.transparent,
                                    tileColor: cWhiteColor,
                                    leading: CircleAvatar(
                                      radius: 22,
                                      backgroundColor:
                                          cGreyColor.withValues(alpha: .5),
                                      child: Icon(
                                        Icons.delete,
                                        color: cBlackColor,
                                      ),
                                    ),
                                    title: Text("Delete Account"),
                                    trailing: Icon(
                                      Icons.chevron_right,
                                      color: cBlackColor,
                                    ),
                                    onTap: () {
                                      showDialog(
                                        barrierDismissible: false,
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          backgroundColor: cWhiteColor,
                                          title: Text(
                                            'Delete Account',
                                            style: TextStyles.getHeadline20(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          content: Text(
                                            'Are you sure you want to Delete account?',
                                            style: TextStyles.getSubTital16(),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Get.back(),
                                              child: Text('No'),
                                            ),
                                            TextButton(
                                              onPressed: () async {
                                                final getStorage = GetStorage();
                                                int userId =
                                                    getStorage.read("userid");
                                                print(userId);
                                                await controller
                                                    .myAccountDeleteApi(
                                                        UserIdReq(
                                                            userId: userId
                                                                .toString()));

                                                await getStorage.erase();

                                                Get.offAllNamed(
                                                    AppRoutes.loginScreen);
                                              },
                                              child: Text('Yes'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      vGap(30),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
