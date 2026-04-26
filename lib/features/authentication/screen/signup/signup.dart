import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/authentication/screen/signup/signup_form.dart';
import '../../../../util/helpers/helper_functions.dart';
import 'package:sphere/features/authentication/screen/signup/signup_form.dart';
import '../../../../common/widgets/success_screen/form_divider.dart';
import '../../../../common/widgets/success_screen/social_buttons.dart';
import '../../../../util/constants/sizes.dart';
import '../../../../util/constants/text-strings.dart';
import '../login/login.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.offAll(() => const LoginScreen()),
          icon: Icon(
            Icons.arrow_back,
            color: dark ? Colors.white : Colors.black,
          ),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: dark
                ? [const Color(0xFF0F172A), const Color(0xFF000000)] // Dark sleek gradient
                : [const Color(0xFFF8FAFC), const Color(0xFFFFFFFF)], // Soft light premium gradient
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: kToolbarHeight + TSizes.defaultSpace, left: TSizes.defaultSpace, right: TSizes.defaultSpace, bottom: TSizes.defaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ///Title
                Text(TTexts.signupTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: TSizes.spaceBtwSections),

                ///Form
                const TSignupForm(),
                const SizedBox(height: TSizes.spaceBtwSections),

                /// Divider
                TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),
                const SizedBox(height: TSizes.spaceBtwSections),

                ///Social Buttons
                const TSocialButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


