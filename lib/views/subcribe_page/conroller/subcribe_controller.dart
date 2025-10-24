import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/routes/app_routes.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/subcribe_page/data/api/subcribe_plan_api.dart';
import 'package:grocery101/views/subcribe_page/data/modal/subcribe_plan_modal.dart';
import 'package:grocery101/views/subcribe_page/data/modal/submit_subscribe_plan_modal.dart';

class SubcribeController extends BaseController {
  SubcribePlanApi subcribePlanApi = SubcribePlanApi();
  SubcribePlanRes? subcribePlanRes;
  SubmitSubscriptionRes? submitSubscriptionRes;


  int userid=GetStorage().read("userid");
  Future<void> subcribePlanDataApi() async {
    try {
      updateLoading(value: true);
      var data = await subcribePlanApi.subcribePlanApi();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is SubcribePlanRes) {
        subcribePlanRes = data;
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
    subcribePlanDataApi();
    super.onInit();
  }

  Future<void> submitSubcribePlanDataApi(SubmitSubscriptionReq body) async {
    try {
      updateLoading(value: true);
      var data = await subcribePlanApi.submitSubcribePlanApi(body);
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is SubmitSubscriptionRes) {
        submitSubscriptionRes = data;
        update();
        if (submitSubscriptionRes?.status == 200) {
        await  Get.toNamed(AppRoutes.subscriptionSuccessScreen);
        } else {
          showGetToustMessage(submitSubscriptionRes?.message ?? "");
        }
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }
}
