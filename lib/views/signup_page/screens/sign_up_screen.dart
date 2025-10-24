import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/views/signup_page/data/modal/signup_modal.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../helper/constants/cTextformfeild.dart';
import '../../../helper/constants/cbutton.dart';
import '../../../helper/constants/colors.dart';
import '../../../helper/constants/image_constants.dart';
import '../../../utils/display_utils.dart';
import '../../../utils/text_styles.dart';
import '../controllers/signup_controller.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  final SignupController controller = Get.put(SignupController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Form(
          key: controller.formKey,
          child: Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  children: [
                    vGap(50),
                    Image.asset(ImageConstants.appLogo, height: 200,width: getWidth(context)/2,),
                    Center(
                      child: Text(
                        'Welcome to GoGoGrocery101',
                        textAlign: TextAlign.center,
                        style: TextStyles.getHeadline20(
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                    vGap(20),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                            text:
                                'We aim to deliver health foods in your\nneighbourhood Gas Stations, Convenience Stores.',
                            style: TextStyles.getSubTital16(
                                fontSize: 14, color: Colors.black54)),
                      ),
                    ),
                    vGap(30),
                    CTextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: controller.fullnameController,
                        hintText: 'Full Name',
                        hintstyle: TextStyle(fontSize: 15, color: cHintColor),
                        fillcolor: cFeildFillColor),
                    vGap(10),
                    IntlPhoneField(
                      controller: controller.mobileController,
                      decoration: InputDecoration(
                        errorStyle: TextStyle(height: 0),
                        counterText: "",
                        hintText: 'Mobile Number',
                        fillColor: cFeildFillColor,
                        filled: true,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 10.0,
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: cBlackColor, width: 0.2),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: cBlackColor, width: 0.2),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: cBlackColor, width: 0.2),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: cBlackColor, width: 0.2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              BorderSide(color: cBlackColor, width: 0.5),
                        ),
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      initialCountryCode: 'US',
                      onCountryChanged: (value) {},
                      onChanged: (phone) {},
                    ),
                    vGap(10),
                    CTextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: controller.emailController,
                        hintText: 'Email Id',
                        hintstyle: TextStyle(fontSize: 15, color: cHintColor),
                        fillcolor: cFeildFillColor),
                    vGap(20),
                    CButton(
                        width: getWidth(context),
                        onPressed: () async {
                          if (controller.formKey.currentState!.validate()) {
                            controller.formKey.currentState!.save();

                            if (controller.fullnameController.text.isEmpty) {
                              showGetToustMessage("Please enter fullname");
                            } else if (controller
                                .mobileController.text.isEmpty) {
                              showGetToustMessage("Please enter mobile number");
                            } else if (controller
                                .emailController.text.isEmpty) {
                              showGetToustMessage("Please enter email");
                            } else if (!checkEmailValidation(
                                controller.emailController.text)) {
                              showGetToustMessage("Please enter valid email");
                            } else {
                              await controller.signupDataApi(SignupReq(
                                  fullName: controller.fullnameController.text,
                                  phone: controller.mobileController.text,
                                  email: controller.emailController.text));

                                  
                            }
                          }
                        },
                        text: Text(
                          "Sign Up",
                          style: TextStyle(
                              color: cWhiteColor, fontWeight: FontWeight.bold),
                        )),
                    vGap(20),
                    InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: Text('Sign In',
                            style:
                                TextStyles.getSubTital18(color: cOrangeColor))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
