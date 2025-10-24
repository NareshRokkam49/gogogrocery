import 'package:flutter/widgets.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/store_page/data/api/store_api.dart';
import 'package:grocery101/views/store_page/data/modal/storeDataRes.dart';

class StoreController extends BaseController {
  final TextEditingController searchController=TextEditingController();

StoreApi storeApi=StoreApi();
StoreListRes? storeListRes;

  
  Future<void> storeListDataApi() async {
    try {
      updateLoading(value: true);
      var data = await storeApi.storeDataApi();
      updateLoading(value: false);
      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is StoreListRes) {
        storeListRes = data;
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
    super.onInit();
    storeListDataApi();
  }
}