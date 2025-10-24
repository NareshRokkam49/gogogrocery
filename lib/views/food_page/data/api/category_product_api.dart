import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/helper/constants/endpoints.dart';
import 'package:grocery101/views/food_page/data/modal/category_by_product_modal.dart';

class CategoryProductApi extends ApiServiceProvider {


   Future<dynamic> categoryProductDataApi() async {
    var data = await postMethod('$appBaseUrl$categoryByProduct', "");

print(data);
    if (data is CommonResponseModel) {
      return data;
    } else {
      return CategoryByProductRes.fromJson(data);
    }
  }
  
}