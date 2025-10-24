import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/privicy_polocy_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class PrivacyPolicyApi extends ApiServiceProvider {


  Future<dynamic>privacyApiData() async {
    var data = await getMethod(
        '$appBaseUrl$privacyPolicy');

    if (data is CommonResponseModel) {
      return data;
    } else {
      return PrivacyPolicyRes.fromJson(data);
    }
  }
  
}