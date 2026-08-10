import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sphere/features/authentication/screen/login/login.dart';
import 'package:sphere/navigation_menu.dart';
import '../../features/authentication/screen/onboarding/onbording.dart';
import '../../features/authentication/screen/signup/verify_email.dart';
import '../../util/exceptions/format_exceptions.dart';
import '../../util/exceptions/platform_exceptions.dart';
class AuthenticationRepository  extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Variables
  final deviceStorage = GetStorage();
  final _supabase = Supabase.instance.client;

  /// Called from main.dart on app launch
  @override
  void onReady(){
    // Remove the native splash screen
    FlutterNativeSplash.remove();
    // Redirect to the appropriate screen
    screenRedirect();

  }

  screenRedirect() async {
    final user = _supabase.auth.currentUser;
    if(user != null) {
      if(user.emailConfirmedAt != null){
        Get.offAll(() => const NavigationMenu());
      } else {
        Get.offAll(() => VerifyEmailScreen(email: user.email));
      }
    }else {
      // Local Storage
      deviceStorage.writeIfNull('IsFirstTime',true);
      // Check if it's the first time launching the app
      deviceStorage.read('IsFirstTime') != true
          ? Get.offAll(() => const LoginScreen()) // redirect to Login Screen if not the first time
          : Get.offAll(const OnBoardingScreen());// Redirect to OnBoarding Screen if It's the first time
    }
  }

  /* -------------------------Email & password sign-in ------------------------------------*/

  /// [EmailAuthentication] - signIn
  Future<AuthResponse> loginWithEmailAndPassword(String email, String password) async {
    try {
      return await _supabase.auth.signInWithPassword(email: email, password: password);
    } catch (e) {
      throw 'Something went wrong while logging in. Please try again';
    }
  }

  /// [EmailAuthentication] - Register
  Future<AuthResponse> registerWithEmailAndPassword(String email, String password) async {
    try {
      return await _supabase.auth.signUp(email: email, password: password);
    } catch (e) {
      throw 'Something went wrong while signing up. Please try again';
    }
  }

  /// [EmailVerification] - MAIL Verification
  Future<void> sendEmailVerification() async {
    try {
      final email = _supabase.auth.currentUser?.email;
      if (email != null) {
        await _supabase.auth.resend(type: OtpType.signup, email: email);
      }
    } catch (e) {
      throw 'Something went wrong while sending verification email. Please try again';
    }
  }


/// [ReAuthentication] - ReAuthentication User
/// [EmailVerification] - MAIL Verification


/// [EmailAuthentication] - forget password

/* -------------------------Email & password sign-in ------------------------------------*/

/// [GoogleAuthentication] -google
/// [FacebookAuthentication] - Facebook

 /* -------------------------Email & password sign-in ------------------------------------*/

/// [LogOutUser] - Validation for any authentication.

Future<void> logout() async {
  try {
    await _supabase.auth.signOut();
    Get.offAll(() => const LoginScreen());
  } catch (e) {
    throw 'Something went wrong while logging out. Please try again';
  }
}
/// [Delete user - Remove user Auth and Firestore Account.






}
