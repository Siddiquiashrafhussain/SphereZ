import 'package:get/get.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  // Observable set to track users we follow by username/ID
  final RxSet<String> followedUsers = <String>{}.obs;

  bool isFollowing(String userId) => followedUsers.contains(userId);

  void toggleFollow(String userId) {
    if (followedUsers.contains(userId)) {
      followedUsers.remove(userId);
    } else {
      followedUsers.add(userId);
    }
  }
}
