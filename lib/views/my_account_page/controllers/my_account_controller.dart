import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/my_account_page/data/api/profile_api.dart';
import 'package:grocery101/views/my_account_page/data/modals/delete_account_modal.dart';
import 'package:grocery101/views/my_account_page/data/modals/profile_res.dart';
import 'package:grocery101/views/my_account_page/data/modals/userid_req.dart';

class MyAccountController extends BaseController {
  MyProfileRes? myProfileRes;
  DeleteAccountRes? deleteAccountRes;
  ProfileApi profileApi = ProfileApi();
  Future<void> myProfileApi(UserIdReq body) async {
    try {
      updateLoading(value: true);
      var data = await profileApi.profileViewApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is MyProfileRes) {
        myProfileRes = data;

        update();
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
    }
  }

  Future<void> myAccountDeleteApi(UserIdReq body) async {
    try {
      updateLoading(value: true);
      var data = await profileApi.deleteAccountApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is DeleteAccountRes) {
        deleteAccountRes = data;

        if (deleteAccountRes?.status == 200) {
          showGetToustMessage(data.message ?? "");
        } else {
          showGetToustMessage(data.message ?? "");
        }

        update();
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
    }
  }

  @override
  void onInit() {
    int userId = GetStorage().read("userid");
    myProfileApi(UserIdReq(userId: userId.toString()));
    super.onInit();
  }
}
