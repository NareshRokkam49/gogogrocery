import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/refun_policy_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class TermCondtionApi extends ApiServiceProvider {


  Future<dynamic>refundPolicyApidata() async {
    var data = await getMethod(
        '$appBaseUrl$termsAndCondtion');
print('$appBaseUrl$refundpolicy');
    if (data is CommonResponseModel) {
      return data;
    } else {
      return RefundPolicyRes.fromJson(data);
    }
  }
  
}