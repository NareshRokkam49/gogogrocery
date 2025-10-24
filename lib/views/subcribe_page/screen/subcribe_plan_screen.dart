import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/modalprogressHUD.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/subcribe_page/conroller/subcribe_controller.dart';
import 'package:grocery101/views/subcribe_page/data/modal/submit_subscribe_plan_modal.dart';
import '../../../utils/text_styles.dart';

class SubscribePlansScreen extends StatefulWidget {
  const SubscribePlansScreen({Key? key}) : super(key: key);

  @override
  State<SubscribePlansScreen> createState() => _SubscribePlansScreenState();
}

class _SubscribePlansScreenState extends State<SubscribePlansScreen> {
  int selectedPlanIndex = 0;
  final SubcribeController controller = Get.put(SubcribeController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubcribeController>(
      builder: (_) => ModalProgressHUD(
        inAsyncCall: controller.loading,
        child: Scaffold(
          body: controller.loading
              ? Container()
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Subscribe Plans",
                        style: TextStyles.getHeadline24(
                          fontWeight: FontWeight.w700,
                          color: cBlackColor,
                        ),
                      ),
                      vGap(8),
                      Text(
                        "Flexible subscription plans delivering fresh, healthy Indian meals to your doorstep",
                        style: TextStyles.getSubTita14(
                          color: cGreyColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      vGap(16),

                      Expanded(
                        child: () {
                          if (controller.subcribePlanRes == null) {
                            return const Center(child: Text("Loading..."));
                          }

                          final planList = controller.subcribePlanRes!.result;
                          if (planList == null || planList.isEmpty) {
                            return const Center(
                              child: Text("No plans available"),
                            );
                          }

                          return ListView.builder(
                            itemCount: planList.length,
                            shrinkWrap: true,
                            primary: false,
                            itemBuilder: (context, index) {
                              final plan = planList[index];
                              final isSelected = (selectedPlanIndex == index);

                              final hasDiscount = (plan.discountPercentage != null &&
                                  plan.discountPercentage! > 0);
                              final discountText = hasDiscount
                                  ? "${plan.discountPercentage}%"
                                  : null;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedPlanIndex = index;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: cWhiteColor,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? cBlackColor
                                          : Colors.grey.shade300,
                                      width: isSelected ? 1.5 : 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.shade200,
                                        blurRadius: 6,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.check_circle,
                                            color: isSelected
                                                ? cBlackColor
                                                : cGreyColor,
                                          ),
                                          hGap(12),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                plan.subscribePlanName ?? "",
                                                style: TextStyles.getSubTital18(
                                                  fontSize: 19,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              vGap(4),
                                              Text(
                                                plan.subscribePlanType ?? "",
                                                style: TextStyles.getSubTita14(
                                                  fontSize: 15,
                                                  color: cBlackColor,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),

                                      // Discount badge
                                      if (discountText != null)
                                        Positioned(
                                          right: 0,
                                          top: 0,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              borderRadius: const BorderRadius.only(
                                                topRight: Radius.circular(12),
                                                bottomLeft: Radius.circular(12),
                                              ),
                                              border: Border.all(
                                                color: cBlackColor,
                                                width: 1,
                                              ),
                                            ),
                                            child: Text(
                                              discountText,
                                              style: const TextStyle(
                                                color: cBlackColor,
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        }(),
                      ),

                      // ─── Buy Button ───
                      SizedBox(
                        width: getWidth(context),
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () async {
                            final planList = controller.subcribePlanRes?.result ?? [];

                            if (planList.isEmpty || selectedPlanIndex >= planList.length) {
                              showGetToustMessage("Please select a subscription plan");
                              return;
                            }

                            final selectedPlan = planList[selectedPlanIndex];

                            await controller.submitSubcribePlanDataApi(
                              SubmitSubscriptionReq(
                                userId: controller.userid.toString(),
                                subscribeId: selectedPlan.id.toString(),
                                amount: selectedPlan.amount.toString(),
                              ),
                            );
                            
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: cBlackColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: Text(
                            "Buy",
                            style: TextStyles.getSubTital18(
                              color: cWhiteColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
