import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/signup_page/data/modal/signup_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class SignupApi extends ApiServiceProvider {


  Future<dynamic> signupApi(SignupReq body) async {
    var data = await postMethod(
        '$appBaseUrl$signup',body.toJson());
print(data);

    if (data is CommonResponseModel) {
      return data;
    } else {
      return SignupRes.fromJson(data);
    }
  }
  
}