import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';

import '../../common/widgets/loaders/animation_loader.dart';

class TFullScreenLoader {




  static void openLoadingDialog(String text, String animation) {
    showDialog(context: Get.overlayContext!,
        barrierDismissible: false,
        builder: (_) => PopScope(
          canPop: false,
            child: Container(
              color:THelperFunctions.isDarkMode(Get.context!)? SColors.dark: SColors.white,
              width: double.infinity,
              height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 250),
                  TAnimationLoaderWidget(text:text, animation: animation, ),
                ],
              ),
            ),
          ),
        ),
    );

  }

  /// Stop the currently  open loading dialog
  /// This method doesn't return anything

  static stopLoading(){
    Navigator.of(Get.overlayContext!).pop();
  }
}
