import 'package:flutter/material.dart';
import '../../../../util/constants/sizes.dart';
import '../../../../util/device/device_utility.dart';
import '../../controllers/onboatding/onbording_controller.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: TDeviceUtils.getAppBarHeight(),
      right: TSizes.defaultSpace,
      child: TextButton(
          onPressed: () => OnBoardingController.instance.skipPage(),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black54,
            textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
          child: const Text('Skip')
      ),
    );
  }
}
