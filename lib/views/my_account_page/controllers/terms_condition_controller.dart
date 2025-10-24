import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/views/my_account_page/data/api/term_condtion_api.dart' show TermCondtionApi;
import 'package:grocery101/views/my_account_page/data/modals/refun_policy_modal.dart';
import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class TermsConditionController extends BaseController {
  TermCondtionApi refundPolicyApi=TermCondtionApi();
RefundPolicyRes? refundPolicyRes;
  Future<void> refundPolicyDataApi() async {
    try {
      updateLoading(value: true);
      var data = await refundPolicyApi.refundPolicyApidata();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is RefundPolicyRes) {
        refundPolicyRes = data;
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

    refundPolicyDataApi();
    super.onInit();
  }
}