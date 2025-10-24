import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/cButton2.dart';
import 'package:grocery101/helper/constants/cTextformfeild.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/hintWithStarWidget.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/my_account_page/controllers/edit_prifile_controller.dart';
import 'package:grocery101/views/my_account_page/data/modals/edit_profile_modal.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class EditProfileScreen extends StatelessWidget {
  final EditProfileController controller = Get.put(EditProfileController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditProfileController>(
      builder: (controller) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          backgroundColor: Colors.grey.shade50,
          appBar: AppBar(
            title: Text("Edit Profile", style: TextStyle(color: cBlackColor)),
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: BackButton(color: cBlackColor),
          ),
          body:controller.loading?Container(): Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  vGap(20),
                  _buildNameField(controller),
                  vGap(10),
                  _buildMobileField(controller),
                  vGap(10),
                  _buildEmailField(controller),
                  vGap(10),
                  HintWithStarWidget(text: "Profile image"),
                  vGap(2),
                  _buildProfileImage(context, controller),
                  vGap(30),
                  _buildSubmitButton(context, controller),
                  vGap(20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNameField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HintWithStarWidget(text: "Full Name"),
        vGap(2),
        CTextFormField(
          controller: controller.nameController,
          borderRadius: 12,
          fillcolor: cBgColor,
          hintText: "Full Name",
        ),
      ],
    );
  }

  Widget _buildMobileField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HintWithStarWidget(text: "Mobile Number"),
        vGap(2),
        AbsorbPointer(
          absorbing: true,
          child: CTextFormField(
            controller: controller.mobileController,
            borderRadius: 12,
            fillcolor: cBgColor,
            hintText: "Mobile Number",
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField(EditProfileController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HintWithStarWidget(text: "Email"),
        vGap(2),
        AbsorbPointer(
          absorbing: true,
          child: CTextFormField(
            controller: controller.emailController,
            borderRadius: 12,
            fillcolor: cBgColor,
            hintText: "Email",
          ),
        ),
      ],
    );
  }

  Widget _buildProfileImage(
      BuildContext context, EditProfileController controller) {
    return InkWell(
      onTap: () => _showImagePickerBottomSheet(context),
      child: Center(
        child: Container(
          height: 150,
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: cBlackColor),
          ),
          child: controller.imageFile != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    controller.imageFile!,
                    fit: BoxFit.cover,
                  ),
                )
              : _buildCachedNetworkImage(controller),
        ),
      ),
    );
  }

  Widget _buildCachedNetworkImage(EditProfileController controller) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: controller.imageUrl ?? '',
        placeholder: (context, url) => Center(
          child: CupertinoActivityIndicator(),
        ),
        errorWidget: (context, url, error) => Icon(
          Icons.person,
          size: 80,
          color: Colors.grey,
        ),
        fit: BoxFit.cover,
      ),
    );
  }
Widget _buildSubmitButton(
    BuildContext context, EditProfileController controller) {
  return Center(
    child: CButton2(
      color: cBlackColor,
      borderRadius: 25,
      width: getWidth(context) / 2,
      onPressed: controller.loading
          ? null
          : () async {
              if (controller.nameController.text.isEmpty) {
                showGetToustMessage("Please enter your name");
                return;
              }
            int phone=int.parse(controller.mobileController.text);
              await controller.updateimage(UpdateProfileReq(
                userId: controller.userid,
                fullName: controller.nameController.text,
                phone: phone,
                email: controller.emailController.text,
                profileImage: controller.imageFile?.path,
              ));
            },
      text: Text(
        "Submit",
        style: TextStyles.getSubTita14(color: cWhiteColor),
      ),
    ),
  );
}

  void _showImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Camera"),
                onTap: () async {
                  Get.back();
                  await checkAndRequestPermissions();
                  if (await Permission.camera.isGranted ||
                      await Permission.storage.isGranted) {
                    controller.pickImage(source: ImageSource.camera);
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text("Gallery"),
                onTap: () async {
                  Get.back();
                  await checkAndRequestPermissions();
                  if (await Permission.camera.isGranted ||
                      await Permission.storage.isGranted) {
                    controller.pickImage(source: ImageSource.gallery);
                  }
                },
              ),
              Divider(),
              ListTile(
                leading: Icon(Icons.close),
                title: Text("Cancel"),
                onTap: () => Get.back(),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> checkAndRequestPermissions() async {
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
    ].request();

    if (statuses.values.any((status) => status.isPermanentlyDenied)) {
      openAppSettings();
    }
  }
}
