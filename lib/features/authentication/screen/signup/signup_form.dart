import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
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
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [

          /// First & Last Name
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) => TValidator.validationEmptyText('First name ', value),
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: TTexts.firstName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
              const SizedBox(width: TSizes.spaceBtwInputFields),
               ///  Last Name
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) => TValidator.validationEmptyText('last name ', value),
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: TTexts.lastName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
            ],
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Username
          TextFormField(
            controller: controller.userName,
            // autovalidateMode: AutovalidateMode.always,
            validator: (value) => TValidator.validationEmptyText('User Name', value),
            expands: false,
            decoration: const InputDecoration(
                labelText: TTexts.username,
                prefixIcon: Icon(Iconsax.user_edit)),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          /// Gender selection field
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Gender',
              prefixIcon: Icon(Icons.person_outline),
            ),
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

          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Email
          TextFormField(
            controller: controller.email,
            validator: (value) => TValidator.validateEmail(value),
            expands: false,
            decoration: const InputDecoration(
                labelText: TTexts.email1, prefixIcon: Icon(Iconsax.direct)),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          ///Phone Number
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => TValidator.validatePHoneNumber(value),
            expands: false,
            decoration: const InputDecoration(
                labelText: TTexts.phoneNo, prefixIcon: Icon(Iconsax.call)),
          ),
          const SizedBox(height: TSizes.spaceBtwInputFields),

          /// Password
          Obx(
               () => TextFormField(
              controller: controller.password,
              validator: (value) => TValidator.validatePassword(value),
              obscureText:controller.hidePassword.value,
              decoration: InputDecoration(
                labelText: TTexts.password,
                prefixIcon: const Icon(Iconsax.password_check),
                suffixIcon:IconButton(
                  onPressed:() => controller.hidePassword.value= !controller.hidePassword.value,
                    icon :Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
                ),
              ),
            ),
          ),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Confirm Password
          // Obx(
          //     () => TextFormField(
          //     controller: controller.confirmPassword,
          //     validator: (value) => TValidator.validateConfirmPassword(value, controller.password.text),
          //     obscureText:controller.hidePassword.value,
          //     decoration: InputDecoration(
          //       labelText: TTexts.passwordConfirm,
          //       prefixIcon: const Icon(Iconsax.password_check),
          //       suffixIcon:IconButton(
          //         onPressed:() => controller.hidePassword.value= !controller.hidePassword.value,
          //         icon :Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
          //       ),
          //     ),
          //   ),
          // ),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Terms&Conditions CheckBox
          const TTermsAndConditionCheckbox(),
          const SizedBox(height: TSizes.spaceBtwSections),

          /// Sign Up button
          SizedBox(
              width: double.infinity,
              child: ElevatedButton(

                 onPressed: () => controller.signup(),
                  child: const Text(TTexts.createAccount))),
        ],
      ),
    );
  }
}
