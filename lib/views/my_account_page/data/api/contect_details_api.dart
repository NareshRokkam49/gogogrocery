import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/my_account_page/data/modals/contect_details_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class ContectDetailsApi extends ApiServiceProvider {


  Future<dynamic> contectDetailsApiData() async {
    var data = await getMethod(
        '$appBaseUrl$contact');

    if (data is CommonResponseModel) {
      return data;
    } else {
      return ContectDetaisRes.fromJson(data);
    }
  }
  
}