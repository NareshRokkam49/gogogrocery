import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery101/helper/constants/colors.dart';
import 'package:grocery101/helper/constants/image_constants.dart';
import 'package:grocery101/utils/display_utils.dart';
import 'package:grocery101/views/btv_page/screens/btv_screen.dart';

class SubscriptionSuccessScreen extends StatelessWidget {
  const SubscriptionSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: cWhiteColor,
      
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height: 150, child: Image.asset(ImageConstants.tickPng)),

                  vGap(30),

                  // Heading
                  const Text(
                    "Thank You for Subscribing!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 16),

                  // Subtext
                  const Text(
                    "We're thrilled to have you on board! Get ready to enjoy fresh, wholesome Indian meals delivered straight to your door.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),

                  vGap(30),

                  // Return to Home Button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Get.offAll(BtvScreen(
                        initialTab: 0,
                      ));
                    },
                    child: const Text("Return to Home"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
