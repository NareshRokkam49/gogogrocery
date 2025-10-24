import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/about_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class AboutApi extends ApiServiceProvider {


  Future<dynamic> aboutApiData() async {
    var data = await getMethod(
        '$appBaseUrl$aboutus');

    if (data is CommonResponseModel) {
      return data;
    } else {
      return AboutsRes.fromJson(data);
    }
  }
  
}