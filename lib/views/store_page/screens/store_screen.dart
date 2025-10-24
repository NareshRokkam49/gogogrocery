import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/utils/text_styles.dart';
import 'package:grocery101/views/store_page/controller/store_controller.dart';
import 'package:grocery101/views/store_page/data/modal/storeDataRes.dart';
import '../../../helper/constants/cTextformfeild.dart';

class StoreScreen extends StatelessWidget {
  StoreScreen({super.key});
  final StoreController controller = Get.put(StoreController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StoreController>(
      builder: (_) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          backgroundColor: cBgColor,
          appBar: AppBar(
            backgroundColor: cBgColor,
            elevation: 0,
            leading: const BackButton(color: cBlackColor),
            title: const Text("Stores", style: TextStyle(color: cBlackColor)),
          ),
          body: controller.loading
              ? Container()
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: CTextFormField(
                        borderRadius: 25,
                        keyboardType: TextInputType.text,
                        controller: controller.searchController,
                        hintText: 'Search store or product',
                        hintstyle:
                            const TextStyle(fontSize: 15, color: cHintColor),
                        fillcolor: cFeildFillColor,
                        suffixIcon: const Icon(Icons.search),
                      ),
                    ),
                    vGap(20),
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          controller.storeListDataApi();
                        },
                        child: controller.storeListRes?.result?.length == 0
                            ? Center(
                                child: Text(
                                "No Data Found",
                                style: TextStyles.getHeadline20(),
                              ))
                            : ListView.builder(
                                itemCount:
                                    controller.storeListRes?.result?.length ??
                                        0,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                itemBuilder: (context, index) {
                                  final sData =
                                      controller.storeListRes?.result?[index];
                                  return _buildStoreCard(sData);
                                },
                              ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }Widget _buildStoreCard(Result? sData) {
  return Card(
    color: cWhiteColor,
    elevation: 5,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Store Image
            Expanded(
              flex: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
              
              
                  child: CachedNetworkImage(
                    imageUrl:
                    
                    sData?.image ?? "",
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const CupertinoActivityIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.store, size: 50, color: Colors.grey),
                  ),
                ),
              ),
            ),
            hGap(16),

            // Store Details
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow("Store Name", sData?.storeName ?? ""),
              
                  _buildInfoRow("Owner Name", sData?.ownerName ?? ""),
              
                  _buildInfoRow("Address", sData?.fullAddress ?? "", maxLines: 3),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _buildInfoRow(String label, String value, {int maxLines = 2}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Text(
        "$label: ",
        style: TextStyles.getSubTita14(
          color: cBlackColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      Expanded(
        child: Text(
          value,
          style: TextStyles.getSubTita14(color: cBlackColor,fontSize:label=="Address"?10:15),
          maxLines: maxLines,

          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );
}

}
