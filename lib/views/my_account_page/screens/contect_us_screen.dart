import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/my_account_page/controllers/contect_details_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/text_styles.dart';

class ContactUsScreen extends StatelessWidget {
  ContactUsScreen({super.key});

  final ContectDetailsController controller =
      Get.put(ContectDetailsController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ContectDetailsController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
         appBar: AppBar(
          backgroundColor: cBgColor,
leading: BackButton(),
title: Text("Contacts",style: TextStyles.getSubTital18(fontSize: 19,fontWeight: FontWeight.w700),),
         ),
          body: controller.loading
              ? Container()
              : controller.contectDetaisRes?.result?.isEmpty ?? true
                  ? Center(child: Text("No contact details available"))
                  : SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              ImageConstants.contectusPng,
                              height: 200,
                            ),
                            vGap(16),
                            Text(
                              "In any case of query please feel free to contact us",
                              textAlign: TextAlign.center,
                              style: TextStyles.getSubTital16(fontSize: 17),
                            ),
                            vGap(16),
                            _buildContactItem(
                              icon: ImageConstants.msgPng,
                              text: controller
                                      .contectDetaisRes?.result?.first.email ??
                                  "",
                              onTap: () => _launchEmail(controller),
                            ),
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Image.asset(ImageConstants.callPng,
                                  width: 24, height: 24),
                              title: Text(
                                  "${controller.contectDetaisRes?.result?.first.phone ?? ""}"),
                              onTap: () => _launchPhone(controller),
                            ),
                            _buildContactItem(
                              icon: ImageConstants.chatPng,
                              text: "Chat with us",
                              onTap: _launchChat,
                            ),
                            vGap(20),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: RichText(
                                text: TextSpan(
                                  style: const TextStyle(
                                      color: Colors.black, fontSize: 16),
                                  children: [
                                    TextSpan(
                                      text: controller.contectDetaisRes?.result
                                              ?.first.about ??
                                          "",
                                    ),
                                    const TextSpan(text: "\n"),
                                    TextSpan(
                                      text: controller.contectDetaisRes?.result
                                              ?.first.email ??
                                          "",
                                      style: const TextStyle(
                                        color: Color(0xff046938),
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap =
                                            () => _launchEmail(controller),
                                    ),
                                  ],
                                ),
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

  Widget _buildContactItem({
    required String icon,
    required dynamic text,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.asset(icon, width: 24, height: 24),
      title: Text(text),
      onTap: onTap,
    );
  }

  Future<void> _launchEmail(ContectDetailsController controller) async {
    final email = controller.contectDetaisRes?.result?.first.email ?? "";
    final Uri emailUri = Uri(scheme: 'mailto', path: email);

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      showGetToustMessage("Could not launch email app");
    }
  }

  Future<void> _launchPhone(ContectDetailsController controller) async {
    final phone = controller.contectDetaisRes?.result?.first.phone ?? "";
    final Uri phoneUri = Uri(scheme: 'tel', path: phone.toString());

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      showGetToustMessage("Mobile number is invalid");
    }
  }

  void _launchChat() {
    showGetToustMessage('Chat feature will be available soon!');
  }
}
