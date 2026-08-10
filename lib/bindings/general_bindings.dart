
import 'package:get/get.dart';

import '../util/popups/network_manager.dart';

import 'package:sphere/common/controllers/theme_controller.dart';
import 'package:sphere/features/app_store/controllers/feed_controller.dart';
import 'package:sphere/features/app_store/controllers/user_controller.dart';

class GeneralBindings extends Bindings{

  @override
   void dependencies(){
    Get.put(NetworkManager());
    Get.put(ThemeController());
    Get.put(FeedController());
    Get.put(UserController());
  }
}
