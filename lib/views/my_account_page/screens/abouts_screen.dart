import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/my_account_page/controllers/about_controller.dart';

class AboutsScreen extends StatelessWidget {
   AboutsScreen({super.key});
final AboutController controller=Get.put(AboutController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AboutController>(
      builder: (controller) => 
       ModalProgressHUD(
        inAsyncCall: controller.loading,
         child: Scaffold(
          backgroundColor: cWhiteColor,
          appBar: AppBar(
            leading: InkWell(
                onTap: () {
                  Get.back();
                },
                child: Icon(Icons.arrow_back, color: cBlackColor)),
            title:controller.loading?Container(): Text(
              controller.aboutsRes?.result?[0].title??"",
              style: TextStyle(color: Color(0xff343434), fontSize: 19,fontWeight: FontWeight.bold),
            ),
            backgroundColor: cCardBgColor,
          ),
          body: controller.loading?Container(): SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: getWidth(context),
                decoration: BoxDecoration(
                    color: cCardBgColor, borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text( controller.aboutsRes?.result?[0].description??"",
                     textAlign: TextAlign.left,
                        style: TextStyles.getSubTital16(color: cTextColor),
                      ),
                      vGap(60),
                    ],
                  ),
                ),
              ),
            ),
          ),
               ),
       ),
    );
  }
}
