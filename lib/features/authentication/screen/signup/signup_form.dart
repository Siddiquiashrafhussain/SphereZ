import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sphere/features/authentication/controllers/signup/signup_controller.dart';
import 'package:sphere/features/authentication/screen/signup/terms_conditions_checkbox.dart';
import '../../../../util/constants/sizes.dart';
import '../../../../util/constants/text-strings.dart';
import '../../../../util/validatiors/validatiors.dart';

class TSignupForm extends StatefulWidget {
  const TSignupForm({
    super.key,
  });

  @override
  State<TSignupForm> createState() => _TSignupFormState();
}

class _TSignupFormState extends State<TSignupForm> {
  InputDecoration _buildPremiumInputDecoration(BuildContext context, String hint, IconData icon, {Widget? suffixIcon}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.inter(
        color: const Color(0xFF929191),
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF929191).withOpacity(0.7), size: 22),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: isDark ? const Color(0xFF1E293B) : Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Theme.of(context).primaryColor.withOpacity(0.5), width: 1.5),
      ),
    );
  }

  Widget _buildPremiumShadowContainer(BuildContext context, Widget child) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.5) : Colors.grey.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [

          /// First & Last Name
          Row(
            children: [
              Expanded(
                child: _buildPremiumShadowContainer(
                  context,
                  TextFormField(
                    controller: controller.firstName,
                    validator: (value) => TValidator.validationEmptyText('First name', value),
                    expands: false,
                    decoration: _buildPremiumInputDecoration(context, TTexts.firstName, CupertinoIcons.person),
                  ),
                ),
              ),
              const SizedBox(width: TSizes.spaceBtwInputFields),
               ///  Last Name
              Expanded(
                child: _buildPremiumShadowContainer(
                  context,
                  TextFormField(
                    controller: controller.lastName,
                    validator: (value) => TValidator.validationEmptyText('Last name', value),
                    expands: false,
                    decoration: _buildPremiumInputDecoration(context, TTexts.lastName, CupertinoIcons.person),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Username
          _buildPremiumShadowContainer(
            context,
            TextFormField(
              controller: controller.userName,
              validator: (value) => TValidator.validationEmptyText('User Name', value),
              expands: false,
              decoration: _buildPremiumInputDecoration(context, TTexts.username, CupertinoIcons.at),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          /// Gender selection field
          _buildPremiumShadowContainer(
            context,
            DropdownButtonFormField<String>(
              decoration: _buildPremiumInputDecoration(context, 'Gender', CupertinoIcons.person_2),
              items: ['Male', 'Female', 'Other'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                // Handle gender selection change
                print('Selected gender: $newValue');
              },
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Email
          _buildPremiumShadowContainer(
            context,
            TextFormField(
              controller: controller.email,
              validator: (value) => TValidator.validateEmail(value),
              expands: false,
              decoration: _buildPremiumInputDecoration(context, TTexts.email1, CupertinoIcons.mail),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Phone Number
          _buildPremiumShadowContainer(
            context,
            TextFormField(
              controller: controller.phoneNumber,
              validator: (value) => TValidator.validatePHoneNumber(value),
              expands: false,
              decoration: _buildPremiumInputDecoration(context, TTexts.phoneNo, CupertinoIcons.phone),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          /// Password
          Obx(
            () => _buildPremiumShadowContainer(
              context,
              TextFormField(
                controller: controller.password,
                validator: (value) => TValidator.validatePassword(value),
                obscureText: controller.hidePassword.value,
                decoration: _buildPremiumInputDecoration(
                  context,
                  TTexts.password,
                  CupertinoIcons.lock,
                  suffixIcon: IconButton(
                    onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                    icon: Icon(
                      controller.hidePassword.value ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                      color: const Color(0xFF929191).withOpacity(0.7),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Terms&Conditions CheckBox
          const TTermsAndConditionCheckbox(),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Sign Up button
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => controller.signup(),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.white : Colors.black,
                foregroundColor: isDark ? Colors.black : Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
              ),
              child: Text(
                TTexts.createAccount,
                style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w600, letterSpacing: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
