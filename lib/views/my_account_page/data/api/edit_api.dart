import 'dart:io';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';
import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/edit_profile_modal.dart';
import 'package:mime/mime.dart';

class EditProfileApi extends ApiServiceProvider {
  Future<dynamic> updateProfileApi(UpdateProfileReq body) async {
    final Map<String, dynamic> formMap = {
      'user_id': body.userId,
      "full_name": body.fullName ?? "",
      "email": body.email ?? "",
      "phone": body.phone ?? "",
    };

    if (body.profileImage != null && body.profileImage!.isNotEmpty) {
      final file = File(body.profileImage!);
      final mimeType = lookupMimeType(body.profileImage!) ?? 'image/jpeg';
      final fileBytes = await file.readAsBytes();

      formMap["profile_image"] = MultipartFile(
        fileBytes,
        filename: file.path.split('/').last,
        contentType: mimeType,
      );
    } else {
      formMap["profile_image"] = "";
    }

    final form = FormData(formMap);

    try {
      final response = await postMethod('$appBaseUrl$updateProfile', form);

      // Debugging print
      print("▶️ API Response: $response");

      if (response is CommonResponseModel) {
        return response;
      } else {
        return UpdateProfileRes.fromJson(response);
      }
    } catch (e) {
      print("❌ updateProfileApi error: $e");
      rethrow;
    }
  }
}
