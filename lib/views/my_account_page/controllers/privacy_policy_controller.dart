import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/views/my_account_page/data/api/privacy_policy_api.dart';
import 'package:grocery101/views/my_account_page/data/modals/privicy_polocy_modal.dart';
import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class PrivacyPolicyController extends BaseController {
  PrivacyPolicyApi privacyPolicyApi=PrivacyPolicyApi();
PrivacyPolicyRes? policyRes;
  Future<void> privacyPolicydataApi() async {
    try {
      updateLoading(value: true);
      var data = await privacyPolicyApi.privacyApiData();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is PrivacyPolicyRes) {
        policyRes = data;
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

    privacyPolicydataApi();
    super.onInit();
  }
}