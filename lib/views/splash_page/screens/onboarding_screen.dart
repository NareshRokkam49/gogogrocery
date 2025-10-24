import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/cButton2.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import '../controller/onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  final OnboardingController controller = Get.put(OnboardingController());

  final List<Map<String, String>> onboardingContents = [
    {
      'image': ImageConstants.onboardingOnePng,
      'title': CStrings.deliverHealthyLiving,
      'subtitle': CStrings.orderHealthyIndia,
    },
    {
      'image': ImageConstants.onboardingTwoPng,
      'title': CStrings.findShopNearYou,
      'subtitle': CStrings.discoverHealthyFood,
    },
    {
      'image': ImageConstants.onboardingThreePng,
      'title': CStrings.takeItHeatIt,
      'subtitle': CStrings.eatHealthyIndian,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.updatePage,
              itemCount: onboardingContents.length,
              itemBuilder: (context, index) {
                final content = onboardingContents[index];
                return OnboardingPage(
                  imagePath: content['image']!,
                  title: content['title']!,
                  subtitle: content['subtitle']!,
                );
              },
            ),
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: OnboardingIndicator(pageCount: onboardingContents.length),
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: CButton2(
                  color: cBlackColor,
                  width: getWidth(context) - 40,
                  height: 45,
                  borderRadius: 15,
                  onPressed: controller.goToLoginScreen,
                  text: Text(
                    'Get started',
                    style: TextStyles.getSubTital16(
                      color: cWhiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingIndicator extends StatelessWidget {
  final int pageCount;

  const OnboardingIndicator({Key? key, required this.pageCount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();

    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(pageCount, (index) {
            return Container(
              width: 8,
              height: 8,
              margin: EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: controller.currentPage.value == index
                    ? cBlackColor
                    : cGreyColor,
              ),
            );
          }),
        ));
  }
}

class OnboardingPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const OnboardingPage({
    Key? key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          vGap(70),
          Container(
            height: 250,
            width: getWidth(context) / 1.5,
            margin: const EdgeInsets.only(bottom: 20, top: 40),
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyles.getHeadline20(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                vGap(16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyles.getSubTital16(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
