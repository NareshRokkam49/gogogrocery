import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:image_picker/image_picker.dart';

import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/my_account_page/data/api/edit_api.dart';
import 'package:grocery101/views/my_account_page/data/modals/profile_res.dart';
import 'package:grocery101/views/my_account_page/data/modals/edit_profile_modal.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart'; 

class EditProfileController extends BaseController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final MyProfileRes myProfileRes = Get.arguments ?? MyProfileRes();
  final EditProfileApi editProfileApi = EditProfileApi();
  int userid = GetStorage().read("userid") ?? 0;

  File? imageFile;
  String? imageUrl;
  UpdateProfileRes? updateProfileRes;

  @override
  void onInit() {
    super.onInit();
    nameController.text = myProfileRes.result?.first.fullName ?? '';
    emailController.text = myProfileRes.result?.first.email ?? '';
    mobileController.text = myProfileRes.result?.first.phone?.toString() ?? '';
    imageUrl = myProfileRes.result?.first.image;
  }

  Future<void> pickImage({required ImageSource source}) async {
    final picked = await ImagePicker().pickImage(source: source);
    if (picked != null) {
      imageFile = File(picked.path);
      update();
    }
  }

  Future<void> updateProfileDataApi(UpdateProfileReq body) async {
    try {
      updateLoading(value: true);

      var data = await editProfileApi.updateProfileApi(body);

      updateLoading(value: false);



      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Profile updated successfully.");
        Get.back();
      } else if (data is UpdateProfileRes) {
        updateProfileRes = data;

        if (updateProfileRes?.status == 200) {
          showGetToustMessage("Profile updated successfully.");
          Get.back();
        } else {
          showGetToustMessage("Failed to update profile.");
        }
      } else {
        showGetToustMessage("Unexpected response from server.");
      }
    } catch (error) {
      print(">>....$error");
      updateLoading(value: false);
      showGetToustMessage("Something went wrong");
    }
  }


updateimage(UpdateProfileReq body) async {
  updateLoading(value: true);

  try {
    final Map<String, dynamic> formMap = {
      'user_id': body.userId.toString(), // ensure it's a String
      "full_name": body.fullName ?? "",
      "email": body.email ?? "",
      "phone": body.phone ?? "",
    };

    if (body.profileImage != null && body.profileImage!.isNotEmpty) {
      final file = File(body.profileImage!);
      final mimeType = lookupMimeType(body.profileImage!) ?? 'image/jpeg';
      final fileBytes = await file.readAsBytes();

      formMap["profile_image"] = MultipartFile.fromBytes(
        fileBytes,
        filename: file.path.split('/').last,
        contentType: MediaType.parse(mimeType),
      );
    } else {
      formMap["profile_image"] = ""; // Pass empty string if no image
    }

    final formData = FormData.fromMap(formMap);

    final response = await Dio().post(
      '$appBaseUrl$updateProfile',
      data: formData,
    );

    formMap.forEach((key, value) {
      print("▶️ $key: $value");
    });

    print("▶️ API Response: ${response.data}");

     UpdateProfileRes.fromJson(response.data);
    updateLoading(value: false);
  } catch (e) {
    updateLoading(value: false);
    Get.back();
    print("❌ Error: $e");
  }
}

}
