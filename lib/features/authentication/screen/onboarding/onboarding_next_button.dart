import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../util/constants/sizes.dart';
import '../../../../util/device/device_utility.dart';
import '../../../../util/helpers/helper_functions.dart';
import '../../controllers/onboatding/onbording_controller.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(
      right: TSizes.defaultSpace,
      bottom: TDeviceUtils.getBottomNavigationBarHeight(),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: dark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: ElevatedButton(
          onPressed: () => OnBoardingController.instance.nextPage(),
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(), 
            backgroundColor: dark ? Colors.white : const Color(0xFF0F172A),
            foregroundColor: dark ? Colors.black : Colors.white,
            padding: const EdgeInsets.all(16),
            elevation: 0,
          ),
          child: const Icon(Iconsax.arrow_right_3),
        ),
      ),
    );
  }
}

