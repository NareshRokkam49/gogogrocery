import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/otp_varification_page/data/modal/otp_modal.dart';
import '../../../../helper/commons/common_model.dart';
import '../../../../helper/constants/app_constants.dart';


class OtpApi extends ApiServiceProvider {


  Future<dynamic> otpApi(OtpReq body) async {
    var data = await postMethod(
        '$appBaseUrl$otpVerify',body.toJson());


    if (data is CommonResponseModel) {
      return data;
    } else {
      return OtpRes.fromJson(data);
    }
  }
  
}