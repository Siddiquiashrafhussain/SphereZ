import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

class LiveStreamController extends GetxController {
  static LiveStreamController get instance => Get.find();

  // Zego AppID and AppSign (Normally stored securely, here as placeholders)
  // For production, always use Zego server-side token generation.
  final int zegoAppID = 1234567890; // Replace with actual AppID
  final String zegoAppSign = 'YOUR_APP_SIGN'; // Replace with actual AppSign

  final _supabase = Supabase.instance.client;

  String get currentUserId {
    return _supabase.auth.currentUser?.id ?? const Uuid().v4();
  }

  String get currentUserName {
    final meta = _supabase.auth.currentUser?.userMetadata;
    if (meta != null && meta.containsKey('username')) {
      return meta['username'];
    }
    return 'User_${currentUserId.substring(0, 4)}';
  }

  // State
  final RxBool isHost = false.obs;

  void startLiveStream(String roomID) {
    isHost.value = true;
    // Here we could also insert a record into Supabase 'live_streams' table
    // so viewers can discover the stream in LiveHomeScreen.
  }

  void joinLiveStream(String roomID) {
    isHost.value = false;
  }
}
