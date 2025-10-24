// lib/views/home_page/controllers/home_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery101/helper/commons/base_controller.dart';
import 'package:grocery101/helper/commons/common_model.dart';
import 'package:grocery101/helper/constants/cString.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/home_page/data/api/home_api.dart';
import 'package:grocery101/views/home_page/data/modal/home_modal.dart';

class HomeController extends BaseController {
  final TextEditingController searchController = TextEditingController();
   int userId=GetStorage().read("userid");

  HomeRes? homeRes;
  HomeApi homeApi = HomeApi();

  List<ProductsList> nonVegList = [];
  List<ProductsList> vegList = [];

  final categories = ['Non Vegetarian', 'Vegetarian'].obs;

  @override
  void onInit() {
    super.onInit();

    homeListApi(HomeReq(userId: userId.toString()));
  }

  Future<void> homeListApi(HomeReq body) async {
    try {
      updateLoading(value: true);
      var data = await homeApi.homeDataApi(body);
      updateLoading(value: false);

      if (data is CommonResponseModel) {
        showGetToustMessage(data.message ?? "Something went wrong.");
      } else if (data is HomeRes) {
        homeRes = data;

        // ---- Split productsData into two lists ----
        nonVegList.clear();
        vegList.clear();
             if(homeRes?.status==400){
              showGetToustMessage(homeRes?.errors??"");
             }
        if (homeRes?.result != null && homeRes!.result!.isNotEmpty) {
          final firstResult = homeRes!.result![0];
          if (firstResult.productsData != null) {
            for (var pd in firstResult.productsData!) {
              final catName = pd.categoryName?? "";

              if (catName.contains('Non Vegetarian')  ) {
                if (pd.productsList != null) {
                  nonVegList.addAll(pd.productsList!);
                }
              } else if (catName.contains('Vegetarian') ) {
                if (pd.productsList != null) {
                  vegList.addAll(pd.productsList!);
                }
              }
            }
          }
        }

        update(); 
      } else {
        showGetToustMessage("Unexpected response type.");
      }
    } catch (e) {
      updateLoading(value: false);
      showGetToustMessage(CStrings.errorOccuredPleaseTryAgain);
    }
  }
}
