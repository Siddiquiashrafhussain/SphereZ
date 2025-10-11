import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sphere/features/authentication/screen/login/login.dart';
import 'package:sphere/navigation_menu.dart';
import '../../features/authentication/screen/onboarding/onbording.dart';
import '../../features/authentication/screen/signup/verify_email.dart';
import '../../util/exceptions/firebase_auth_exceptions.dart';
import '../../util/exceptions/firebase_exceptions.dart';
import '../../util/exceptions/format_exceptions.dart';
import '../../util/exceptions/platform_exceptions.dart';

class AuthenticationRepository  extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  /// Called from main.dart on app launch
  @override
  void onReady(){
    // Remove the native splash screen
    FlutterNativeSplash.remove();
    // Redirect to the appropriate screen
    screenRedirect();

  }

  screenRedirect() async {
    final user = _auth.currentUser;
    if(user != null) {
      if(user.emailVerified){
        Get.offAll(() => const NavigationMenu());
      } else {
        Get.offAll(() => VerifyEmailScreen(email: _auth.currentUser?.email));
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

/// [EmailAuthentication] - Register
Future<UserCredential> registerWithEmailAndPassword(String email, String password) async{
  try{
    return await _auth.createUserWithEmailAndPassword(email: email, password: password);
  } on FirebaseAuthException catch(e) {
    throw TFirebaseAuthException(e.code).message;
  } on FirebaseException catch (e) {
    throw TFirebaseException(e.code).message;
  } on FormatException catch (_) {
    throw const TFormatException();
  } on PlatformException catch (e) {
    throw TPlatformException(e.code).message;
  } catch (e){
    throw 'Something went wrong. Please try again';
  }
}
/// [EmailVerification] - MAIL Verification
Future<void> sendEmailVerification() async{
  try{
    await _auth.currentUser?.sendEmailVerification();
  }  on FirebaseAuthException catch(e) {
    throw TFirebaseAuthException(e.code).message;
  } on FirebaseException catch (e) {
    throw TFirebaseException(e.code).message;
  } on FormatException catch (_) {
    throw const TFormatException();
  } on PlatformException catch (e) {
    throw TPlatformException(e.code).message;
  } catch (e){
    throw 'Something went wrong. Please try again';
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

Future<void>logout()async {
  try {
    await FirebaseAuth.instance.signOut();
    Get.offAll(() => const LoginScreen());
  }  on FirebaseAuthException catch(e) {
    throw TFirebaseAuthException(e.code).message;
  } on FirebaseException catch (e) {
    throw TFirebaseException(e.code).message;
  } on FormatException catch (_) {
    throw const TFormatException();
  } on PlatformException catch (e) {
    throw TPlatformException(e.code).message;
  } catch (e){
    throw 'Something went wrong. Please try again';
  }
}
/// [Delete user - Remove user Auth and Firestore Account.






}