import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/cTextformfeild.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/home_page/data/modal/home_modal.dart';
import '../controllers/home_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          backgroundColor: cWhiteColor,
          body: controller.loading
              ? Container()
              : RefreshIndicator(
                  onRefresh: () async {
                    await controller.homeListApi(
                        HomeReq(userId: controller.userId.toString()));
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Welcome Header ──
                        vGap(10),
                        Container(
                          decoration: BoxDecoration(color: cWhiteColor),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: cBgColor, width: 2),
                                      ),
                                      child: CircleAvatar(
                                        radius: 20,
                                        backgroundColor: Colors.transparent,
                                        child: ClipOval(
                                          child: CachedNetworkImage(
                                            imageUrl: controller
                                                    .homeRes
                                                    ?.result?[0]
                                                    .userData
                                                    ?.profileImage ??
                                                "",
                                            fit: BoxFit.cover,
                                            width: 60,
                                            height: 60,
                                            placeholder: (context, url) =>
                                                const Center(
                                              child: SizedBox(
                                                height: 25,
                                                width: 25,
                                                child:
                                                    CupertinoActivityIndicator(),
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    Icon(Icons.error),
                                          ),
                                        ),
                                      ),
                                    ),
                                    hGap(10),
                                    Expanded(
                                      child: Text(
                                        'Welcome  ${controller.homeRes?.result?[0].userData?.fullName?.capitalizeFirst ?? ""}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyles.getSubTital16(
                                          color: cBlackColor,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              vGap(10),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 15),
                                child: CTextFormField(
                                  borderRadius: 25,
                                  keyboardType: TextInputType.text,
                                  controller: controller.searchController,
                                  hintText: 'Search product',
                                  hintstyle: TextStyle(
                                    fontSize: 15,
                                    color: cHintColor,
                                  ),
                                  fillcolor: cFeildFillColor,
                                  suffixIcon: Icon(Icons.search),
                                  onChanged: (value) {},
                                ),
                              ),
                              vGap(20),

                              Container(
                                height: 200,
                                child: controller.homeRes?.result?.first
                                            .bannerData?.length ==
                                        0
                                    ? Center(
                                        child: Text(
                                        "No banners found",
                                        style: TextStyles.getHeadline20(
                                            fontWeight: FontWeight.w500),
                                      ))
                                    : ListView.builder(
                                        itemCount: controller
                                                .homeRes
                                                ?.result?[0]
                                                .bannerData
                                                ?.length ??
                                            0,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (context, index) {
                                          final hData = controller.homeRes
                                              ?.result?[0].bannerData?[index];
                                          return Container(
                                            width: getWidth(context) * 0.9,
                                            margin: EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: CachedNetworkImage(
                                              imageUrl: hData?.image ?? "",
                                              imageBuilder:
                                                  (context, imageProvider) =>
                                                      Container(
                                                width: getWidth(context),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  image: DecorationImage(
                                                    image: imageProvider,
                                                    fit: BoxFit.fill,
                                                  ),
                                                ),
                                              ),
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child: SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child:
                                                      CupertinoActivityIndicator(),
                                                ),
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topRight:
                                                        Radius.circular(10),
                                                    topLeft:
                                                        Radius.circular(10),
                                                  ),
                                                ),
                                                child: Icon(Icons.error),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ),

                              vGap(20),

                              // ── Food We Serve Title ──
                              Text(
                                'Food We Serve',
                                style: TextStyles.getHeadline24(
                                  color: cBlackColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ── Non Vegetarian Section ──
                        Container(
                          height: 50,
                          width: getWidth(context),
                          color: cBgColor,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                "Non Vegetarian",
                                textAlign: TextAlign.left,
                                style: TextStyles.getSubTital16(
                                  fontWeight: FontWeight.w600,
                                  color: cBlackColor,
                                ),
                              ),
                            ),
                          ),
                        ),

                        Container(
                          decoration: BoxDecoration(
                            color: cWhiteColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 220,
                          child: controller.nonVegList.isEmpty
                              ? Center(
                                  child: Text(
                                    'No non-veg products found',
                                    style: TextStyles.getSubTita14(
                                        color: cHintColor),
                                  ),
                                )
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: controller.nonVegList.length,
                                  itemBuilder: (context, index) {
                                    final pData1 = controller.nonVegList[index];
                                    final imageUrl =
                                        'https://gogogrocery.dashboardplus.in/${pData1.image}';
                                    return Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: cBlackColor, width: .5),
                                      ),
                                      width: getWidth(context) * 0.35,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          vGap(15),
                                          Center(
                                            child: CachedNetworkImage(
                                              imageUrl: imageUrl,
                                              imageBuilder:
                                                  (context, imageProvider) =>
                                                      Container(
                                                width: getWidth(context) * 0.3,
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  image: DecorationImage(
                                                    image: imageProvider,
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                              ),
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child: SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child:
                                                      CupertinoActivityIndicator(),
                                                ),
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topRight:
                                                        Radius.circular(10),
                                                    topLeft:
                                                        Radius.circular(10),
                                                  ),
                                                ),
                                                child: Icon(Icons.error),
                                              ),
                                            ),
                                          ),
                                          vGap(10),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Text(
                                              pData1.title ?? "",
                                              style: TextStyles.getSubTita14(),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          vGap(10),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                        ),

                        // ── Vegetarian Section ──
                        Container(
                          height: 50,
                          width: getWidth(context),
                          color: cBgColor,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                "Vegetarian",
                                textAlign: TextAlign.left,
                                style: TextStyles.getSubTital16(
                                  fontWeight: FontWeight.w600,
                                  color: cBlackColor,
                                ),
                              ),
                            ),
                          ),
                        ),

                        Container(
                          decoration: BoxDecoration(
                            color: cWhiteColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          height: 220,
                          child: controller.vegList.isEmpty
                              ? Center(
                                  child: Text(
                                    'No vegetarian products found',
                                    style: TextStyles.getSubTita14(
                                        color: cHintColor),
                                  ),
                                )
                              : ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: controller.vegList.length,
                                  itemBuilder: (context, index) {
                                    final pData2 = controller.vegList[index];
                                    final imageUrl =
                                        'https://gogogrocery.dashboardplus.in/${pData2.image}';
                                    return Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: cBlackColor, width: .5),
                                      ),
                                      width: getWidth(context) * 0.35,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          vGap(15),
                                          Center(
                                            child: CachedNetworkImage(
                                              imageUrl: imageUrl,
                                              imageBuilder:
                                                  (context, imageProvider) =>
                                                      Container(
                                                width: getWidth(context) * 0.3,
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  image: DecorationImage(
                                                    image: imageProvider,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                              placeholder: (context, url) =>
                                                  const Center(
                                                child: SizedBox(
                                                  height: 25,
                                                  width: 25,
                                                  child:
                                                      CupertinoActivityIndicator(),
                                                ),
                                              ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                    topRight:
                                                        Radius.circular(10),
                                                    topLeft:
                                                        Radius.circular(10),
                                                  ),
                                                ),
                                                child: Icon(Icons.error),
                                              ),
                                            ),
                                          ),
                                          vGap(10),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Text(
                                              pData2.title ?? "",
                                              style: TextStyles.getSubTita14(),
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          vGap(10),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
