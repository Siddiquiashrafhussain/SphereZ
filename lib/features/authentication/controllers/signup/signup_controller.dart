import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/data/repositories_authentication/authentication_repository.dart';
import 'package:sphere/data/user/user_repository.dart';
import 'package:sphere/util/constants/image_strings.dart';
import 'package:sphere/util/popups/full_screen_loader.dart';

import '../../../../util/popups/loaders.dart';
import '../../../../util/popups/network_manager.dart';
import '../../screen/signup/verify_email.dart';
import '../model/user_model.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final hidePassword = true.obs; // observable for hiding/showing password
  final privacyPolicy =
      true.obs; // observable for for privacy policy acceptance
  final firstName = TextEditingController(); // Controller for firstName input
  final lastName = TextEditingController(); // Controller for lastName input
  final userName = TextEditingController(); // Controller for userName input
  final gender = TextEditingController(); // Controller for gender  input
  final email = TextEditingController(); // Controller for email  input
  final phoneNumber =
      TextEditingController(); // Controller for phoneNumber   input
  final password = TextEditingController(); // Controller for password  input
  final confirmPassword =
      TextEditingController(); // Controller for confirm Password  input
  GlobalKey<FormState> signupFormKey =
      GlobalKey<FormState>(); // form key for from validation

  void signup() async {
    try {
      // start Loading
      TFullScreenLoader.openLoadingDialog(
          'We are processing yor information.....', TImages.doccerAnimation);

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();

      if (!isConnected) {
        // Remove Loader
        TFullScreenLoader.stopLoading();
        return;
         }

      // Form Validation
      if (!signupFormKey.currentState!.validate()) { // Remove Loader
        TFullScreenLoader.stopLoading();
        return;
         }
      // Privacy Policy Check

      if (!privacyPolicy.value) {
        TLoaders.waringSnackBar(
          title: 'Accept Privacy Policy',
          message:'In order to create account, you must have to read and accept the Privacy Policy & Terms of Use.',
        );
        return;
      }

      // Register user in the firebase authentication & Save user data in the firebase

      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
              email.text.trim(), password.text.trim());

      // save Authentication user data  in the Firebase Firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        userName: userName.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
        displayName: '',
        subscriptions: [],
        userId: '',
        description: '',
        type: '',
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      // Remove Loader
      TFullScreenLoader.stopLoading();

      // show Success message
      TLoaders.successSnackBar(title:'Congratulation', message: 'your account has been created ! Verify email to continue.');

      // move to Verify Email Screen
      Get.to(() => VerifyEmailScreen(email: email.text.trim() ));

    } catch (e) {
      // Remove Loader
      TFullScreenLoader.stopLoading();

      // Show ame Generic Error to the use
      TLoaders.errorSnackBar(title: 'Oh snap!', message: '');
    }
  }
}
