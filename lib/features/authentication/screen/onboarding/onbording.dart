import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../util/constants/image_strings.dart';
import '../../../../util/constants/text-strings.dart';
import '../../controllers/onboatding/onbording_controller.dart';
import 'onboarding_dot_navigation.dart';
import 'onboarding_next_button.dart';
import 'onboarding_page.dart';
import 'onboarding_skip.dart';



class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// OnBoarding controller to handle Logic
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: Stack(
        children: [
          /// Horizontal Scrollable Pages
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: TImages.onBoardingImage1,
                title: TTexts.onBoardingTitle1,
                subTitle: TTexts.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: TImages.onBoardingImage2,
                title: '',
                subTitle: '',
              ),
              OnBoardingPage(
                image: TImages.onBoardingImage3,
                title: '',
                subTitle: '',
              ),OnBoardingPage(
                image: TImages.onBoardingImage4, title: '', subTitle: '',
              ),
            ],
          ),

          ///Skip Button
          const OnBoardingSkip(),

          /// Dot Navigation SmoothPageIndicator
          const OnBoardingDotNavigation(),


          /// Circular Button
          const OnBoardingNextButton(),

        ],
      ),
    );
  }
}




