import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:sphere/util/helpers/helper_functions.dart';

import '../constants/colors.dart';

class TLoaders{
 static hideSnackBar()=> ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();
 static customToast({required message}) {
   ScaffoldMessenger.of(Get.context!).showSnackBar(
       SnackBar(
         elevation:0,
         duration: const Duration(seconds: 3),
         backgroundColor:Colors.transparent,
         content: Container(
           padding: const EdgeInsets.all(12.0),
           margin: const EdgeInsets.symmetric(horizontal: 30),
           decoration: BoxDecoration(
             borderRadius: BorderRadius.circular(30),
             color: THelperFunctions.isDarkMode(Get.context!) ? SColors.darkerGrey.withOpacity(0.9) : SColors.grey.withOpacity(0.9),
           ),
           child: Center(child: Text(message, style: Theme.of(Get.context!).textTheme.labelLarge)),
         )
       )
   );
  }
  
  static void successSnackBar({required title , massage = '', duration=1, required String message}) {
    Get.snackbar(
      title,
      massage,
      isDismissible:true,
      shouldIconPulse:true,
      colorText: SColors.white,
      backgroundColor: SColors.primary,
      snackPosition : SnackPosition.BOTTOM,
      duration: Duration(seconds:duration),
      margin: const EdgeInsets.all(0),
      icon: const Icon(Iconsax.check, color: SColors.white),

    );
  }

  static void waringSnackBar({required title , massage = '', required String message}) {
    Get.snackbar(
      title,
      massage,
      isDismissible:true,
      shouldIconPulse:true,
      colorText: SColors.white,
      backgroundColor: Colors.orange,
      snackPosition : SnackPosition.BOTTOM,
      duration: const Duration(seconds:3),
      margin: const EdgeInsets.all(20),
      icon: const Icon(Iconsax.warning_2, color: SColors.white),
      
    );
  }


 static void errorSnackBar({required title , massage = '', required String message,}) {
   Get.snackbar(
     title,
     massage,
     isDismissible:true,
     shouldIconPulse:true,
     colorText: SColors.white,
     backgroundColor: Colors.red.shade600,
     snackPosition : SnackPosition.BOTTOM,
     duration: const Duration(seconds:3),
     margin: const EdgeInsets.all(20),
     icon: const Icon(Iconsax.warning_2, color: SColors.white),

   );
 }

}
