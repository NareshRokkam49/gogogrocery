import 'package:get/get.dart';
import 'package:grocery101/views/food_page/screens/food_details_screen.dart';
import 'package:grocery101/views/login_page/screens/login_screen.dart';
import 'package:grocery101/views/my_account_page/screens/contect_us_screen.dart';
import 'package:grocery101/views/my_account_page/screens/edit_profile_screen.dart';
import 'package:grocery101/views/my_account_page/screens/my_account_screen.dart';
import 'package:grocery101/views/my_account_page/screens/privacy_policyScreen.dart';
import 'package:grocery101/views/my_account_page/screens/refund_policy_screen.dart';
import 'package:grocery101/views/my_account_page/screens/termsAndConditions_screen.dart';
import 'package:grocery101/views/order_page/screens/order_succus_screen.dart' show OrderSuccusScreen;
import 'package:grocery101/views/otp_varification_page/screen/otp_varification_screen.dart';
import 'package:grocery101/views/splash_page/screens/onboarding_screen.dart';
import 'package:grocery101/views/subcribe_page/screen/subcription_history_screen.dart';
import 'package:grocery101/views/subcribe_page/screen/subcription_succus_screen.dart';
import '../views/my_account_page/screens/abouts_screen.dart';
import '../views/otp_varification_page/binding/otp_binding.dart';
import '../views/signup_page/screens/sign_up_screen.dart';
import '../views/splash_page/binding/splash_binding.dart';
import '../views/splash_page/screens/splash_screen.dart';
import 'app_routes.dart';

abstract class AppPages {
  static final routes = [
    //login module
    GetPage(
        binding: SplashScreenBinding(),
        name: AppRoutes.splashScreen,
        page: () => SplashScreen()),
    GetPage(
      name: AppRoutes.onboardingScreen,
      page: () => OnboardingScreen(),
    ),

    GetPage(
      name: AppRoutes.loginScreen,
      page: () => LoginScreen(),
    ),



       GetPage(
      name: AppRoutes.signupScreen,
      page: () => SignUpScreen(),
    ),
    GetPage(
      binding: OtpBinding(),
      name: AppRoutes.otpVerifyScreen,
      page: () => OtpVarificationScreen(),
    ),
//my account page
    GetPage(
      name: AppRoutes.aboutsScreen,
      page: () => AboutsScreen(),
    ),

    GetPage(
      name: AppRoutes.termsandconditionsScreen,
      page: () => TermsandconditionsScreen(),
    ),
    GetPage(
      name: AppRoutes.privacyPolicyScreen,
      page: () => PrivacyPolicyscreen(),
    ),
    GetPage(
      name: AppRoutes.contectUsScreen,
      page: () => ContactUsScreen(),
    ),

      GetPage(
      name: AppRoutes.myAccountScreen,
      page: () => MyAccountScreen(),
    ),
    GetPage(
      name: AppRoutes.refundPolicyScreen,
      page: () => RefundPolicyScreen(),
    ),
       GetPage(
      name: AppRoutes.editProfileScreen,
      page: () => EditProfileScreen(),
    ),

//
       GetPage(
      name: AppRoutes.subscriptionSuccessScreen,
      page: () => SubscriptionSuccessScreen(),
    ),
       GetPage(
      name: AppRoutes.subscriptionHistoryScreen,
      page: () => SubscriptionHistoryScreen(),
    ),
   GetPage(
      name: AppRoutes.orderSuccusScreen,
      page: () => OrderSuccusScreen(),
    ),
       GetPage(
      name: AppRoutes.foodDetailsScreen,
      page: () => FoodDetailsScreen(),
    ),
  ];


  
}
