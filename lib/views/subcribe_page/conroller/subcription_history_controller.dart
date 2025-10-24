import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/my_account_page/controllers/my_account_controller.dart';
import 'package:grocery101/views/my_account_page/data/modals/userid_req.dart';
import 'package:grocery101/views/subcribe_page/data/api/subcription_history_api.dart';
import 'package:grocery101/views/subcribe_page/data/modal/subcription_history_modal.dart';

class SubcriptionHistoryController extends BaseController {
  SubcriptionHistoryApi subcriptionHistoryApi = SubcriptionHistoryApi();
  final MyAccountController profilecontroller = Get.put(MyAccountController());

  SubcriptionHistoryRes? subcriptionHistoryRes;
  final getStorage = GetStorage();
  int userId = GetStorage().read("userid") ?? 0;
  String fullName = GetStorage().read("fullName") ?? "";
  String profileImage = GetStorage().read("profileImage") ?? "";
  String email = GetStorage().read("email") ?? "";

  Future<void> subcribeHistoryDataApi(UserIdReq body) async {
    try {
      updateLoading(value: true);
      var data = await subcriptionHistoryApi.subcribeHistApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is SubcriptionHistoryRes) {
        subcriptionHistoryRes = data;
        update();
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }

  @override
  void onInit() {
    print(">>>>>>>>>>>..${profileImage}");
    subcribeHistoryDataApi(UserIdReq(userId: userId.toString()));
    super.onInit();
  }
}
