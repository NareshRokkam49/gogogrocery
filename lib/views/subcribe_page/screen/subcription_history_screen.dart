import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart' show CupertinoActivityIndicator;
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:grocery101/helper/constants/cappbar.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart' show TextStyles;
import 'package:grocery101/views/subcribe_page/conroller/subcription_history_controller.dart';

class SubscriptionHistoryScreen extends StatelessWidget {
  SubscriptionHistoryScreen({Key? key}) : super(key: key);

  final SubcriptionHistoryController controller =
      Get.put(SubcriptionHistoryController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubcriptionHistoryController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          backgroundColor: cWhiteColor,
          appBar: CappBar(),
          body: controller.loading
              ? Container()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    vGap(5),

                    // User header
                    Container(
                      width: getWidth(context),
                      color: cCardBgColor,
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 8),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: Colors.transparent,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: controller.profilecontroller
                                        .myProfileRes?.result?.first.image ??
                                    "",
                                fit: BoxFit.cover,
                                width: 60,
                                height: 60,
                                placeholder: (context, url) => const Center(
                                  child: SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CupertinoActivityIndicator(),
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.person),
                              ),
                            ),
                          ),
                          hGap(10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller
                                        .profilecontroller
                                        .myProfileRes
                                        ?.result
                                        ?.first
                                        .fullName
                                        ?.capitalizeFirst ??
                                    "",
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                controller.profilecontroller.myProfileRes
                                        ?.result?.first.email ??
                                    "",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    vGap(20),

                    // Balance Card
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: Container(
                          width: getWidth(context),
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: cWhiteColor,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                "Your Balance",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w500),
                              ),
                              vGap(10),
                              Text(
                                "${controller.subcriptionHistoryRes?.result?.yourBalance ?? "0"} USD",
                                style: TextStyle(
                                    fontSize: 28, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    vGap(30),

                    // History title
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Text(
                        "History Subscriptions",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),

                    vGap(12),

                    // Subscription list
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: controller.subcriptionHistoryRes?.result
                                    ?.userHistorySubscriptions?.length ==
                                0
                            ? Center(
                                child: Image.asset(
                                ImageConstants.noHistoryFound,
                                height: 200,
                              ))
                            : ListView.builder(
                                itemCount: controller
                                        .subcriptionHistoryRes
                                        ?.result
                                        ?.userHistorySubscriptions
                                        ?.length ??
                                    0,
                                itemBuilder: (context, index) {
                                  final hData = controller
                                      .subcriptionHistoryRes
                                      ?.result
                                      ?.userHistorySubscriptions?[index];
                                  return Card(
                                    color: cWhiteColor,
                                    elevation: 5,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(5),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  hData?.subscribePlanName ??
                                                      "",
                                                  style:
                                                      TextStyles.getSubTital16(
                                                          fontWeight:
                                                              FontWeight.w500),
                                                ),
                                                vGap(5),
                                                Text(
                                                  "Discount: ${hData?.discountPercentage ?? ""}%",
                                                  style: const TextStyle(
                                                      fontSize: 13,
                                                      color: Colors.grey),
                                                ),
                                                Text(
                                                  "Days: ${hData?.subscribePlanName ?? ""}",
                                                  style: const TextStyle(
                                                      fontSize: 13,
                                                      color: Colors.grey),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Text(
                                            hData?.amount ?? "",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
