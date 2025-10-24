import 'package:permission_handler/permission_handler.dart';

permisson() async {
  var a = await Permission.mediaLibrary.isGranted;
  if (a == true) {
  } else {
    Permission.mediaLibrary.request();
  }
  if (await Permission.mediaLibrary.isPermanentlyDenied) {
    openAppSettings();
  }
}
