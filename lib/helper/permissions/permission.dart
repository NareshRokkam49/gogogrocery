import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:grocery101/helper/constants/colors.dart';
Future<void> checkAndRequestPermissions() async {
  final cameraStatus = await Permission.camera.status;
  final storageStatus = await Permission.storage.status;

  if (cameraStatus.isGranted && storageStatus.isGranted) {
    return;
  }

  if (cameraStatus.isPermanentlyDenied || storageStatus.isPermanentlyDenied) {
    openAppSettingsDialog();
    return;
  }

  if (cameraStatus.isDenied || storageStatus.isDenied) {
    showPermissionExplanationDialog();
  } else {
    requestPermissions();
  }
}

Future<void> requestPermissions() async {
  final statuses = await [
    Permission.camera,
    Permission.storage,
  ].request();

  final cameraStatus = statuses[Permission.camera];
  final storageStatus = statuses[Permission.storage];

  if (cameraStatus!.isGranted && storageStatus!.isGranted) {
    Get.back(); // Close dialog if permissions granted
    return;
  }

  if (cameraStatus.isPermanentlyDenied || storageStatus!.isPermanentlyDenied) {
    openAppSettingsDialog();
  }
}

void showPermissionExplanationDialog() {
  Get.dialog(
    AlertDialog(
      backgroundColor: cWhiteColor,
      title: const Text("Permissions Required"),
      content: const Text(
        "This app requires camera and storage access to work correctly. Please grant the permissions.",
      ),
      actions: [
        TextButton(
          child: const Text("Retry"),
          onPressed: () async {
            Get.back(); // Close dialog
            await requestPermissions(); // Retry requesting permissions
          },
        ),
        TextButton(
          child: const Text("Cancel"),
          onPressed: () => Get.back(),
        ),
      ],
    ),
  );
}

void openAppSettingsDialog() {
  Get.dialog(
    AlertDialog(
      backgroundColor: cWhiteColor,
      title: const Text("Permissions Required"),
      content: const Text(
        "Camera or storage permission is permanently denied. Please open app settings and enable it manually.",
      ),
      actions: [
        TextButton(
          child: const Text("Open Settings"),
          onPressed: () async {
            await openAppSettings();
            Get.back(); // Close dialog after opening settings
          },
        ),
        TextButton(
          child: const Text("Cancel"),
          onPressed: () => Get.back(),
        ),
      ],
    ),
  );
}
