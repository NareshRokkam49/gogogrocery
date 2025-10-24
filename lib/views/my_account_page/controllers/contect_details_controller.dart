import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/views/my_account_page/data/api/contect_details_api.dart';
import 'package:grocery101/views/my_account_page/data/modals/contect_details_modal.dart';
import '../../../helper/commons/common_model.dart';
import '../../../helper/constants/cString.dart';
import '../../../utils/display_utils.dart';

class ContectDetailsController extends BaseController {
  ContectDetailsApi contectDetailsApi = ContectDetailsApi();
  ContectDetaisRes? contectDetaisRes;

  Future<void> contectDetailsApiData() async {
    try {
      updateLoading(value: true);
      var data = await contectDetailsApi.contectDetailsApiData();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is ContectDetaisRes) {
        contectDetaisRes = data;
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
    contectDetailsApiData();
    super.onInit();
  }
}
