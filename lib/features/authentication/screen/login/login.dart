import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/authentication/screen/login/widgets/login_form.dart';
import 'package:sphere/features/authentication/screen/login/widgets/login_header.dart';
import '../../../../common/styles/spacing_styles.dart';

import '../../../../common/widgets/success_screen/form_divider.dart';
import '../../../../common/widgets/success_screen/social_buttons.dart';
import '../../../../util/constants/sizes.dart';
import '../../../../util/constants/text-strings.dart';
import '../../../../util/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);

    return Scaffold(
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
            padding: TSpacingStyle.paddingWithAppBarHeight,
            child: Column(
              children: [
                /// Logo, Title & Sub-Title
                TLoginHeader(dark: dark),

                ///Form
                const TLoginForm(),
                const SizedBox(height : TSizes.spaceBtwSections),

                /// Divider
                TFormDivider(dividerText: TTexts.orSignInWith.capitalize!),
                const SizedBox(height : TSizes.spaceBtwSections),

                /// Footer
                const TSocialButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

