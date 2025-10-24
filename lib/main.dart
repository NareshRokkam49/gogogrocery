import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grocery101/helper/api/api_client.dart';
import 'package:grocery101/helper/constants/app_constants.dart';
import 'package:grocery101/routes/app_routes.dart';

import 'helper/constants/colors.dart';
import 'routes/app_pages.dart';

// //background services
// @pragma('vm:entry-point')
// Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  // FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);
  await initServices();
  await GetStorage.init();
  await initServices();

  await GetStorage.init();
  
  runApp(Grocery101App());
}

Future<void> initServices() async {
  Get.put(ApiServiceProvider, permanent: true);
}

class Grocery101App extends StatelessWidget {
  const Grocery101App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: _buildAppTheme(context),
      getPages: AppPages.routes,
      initialRoute: AppRoutes.initial,
      defaultTransition: Transition.rightToLeftWithFade,
    );
  }

  ThemeData _buildAppTheme(BuildContext context) {
    return ThemeData(
      textTheme: GoogleFonts.openSansTextTheme(Theme.of(context).textTheme).apply(
        bodyColor: cBlackColor,
        displayColor: cWhiteColor,
      ),
      primaryColor: cWhiteColor,
      scaffoldBackgroundColor: cWhiteColor,
      appBarTheme: AppBarTheme(backgroundColor: cprimaryColor),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
