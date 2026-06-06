import 'dart:async';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:sphere/features/app_store/controllers/live_stream_controller.dart';

class RandomChatController extends GetxController {
  static RandomChatController get instance => Get.find();

  final _supabase = Supabase.instance.client;
  
  // Reuse Zego Config from LiveStreamController
  final LiveStreamController liveController = Get.put(LiveStreamController());

  final RxBool isSearching = false.obs;
  final RxString matchedRoomId = ''.obs;
  final RxString statusMessage = 'Tap to start searching'.obs;
  
  RealtimeChannel? _queueSubscription;

  @override
  void onClose() {
    _cancelSearch();
    super.onClose();
  }

  Future<void> startSearch() async {
    isSearching.value = true;
    matchedRoomId.value = '';
    statusMessage.value = 'Looking for someone...';

    final userId = liveController.currentUserId;

    try {
      // 1. Look for an existing user waiting in the queue
      final waitingUsers = await _supabase
          .from('random_chat_queue')
          .select()
          .isFilter('matched_user_id', null)
          .neq('user_id', userId)
          .limit(1);

      if (waitingUsers.isNotEmpty) {
        // Match found! Join their room.
        final targetUser = waitingUsers.first;
        final roomId = targetUser['room_id'];

        // Update the queue record so no one else joins
        await _supabase
            .from('random_chat_queue')
            .update({'matched_user_id': userId})
            .eq('id', targetUser['id']);

        statusMessage.value = 'Match found!';
        matchedRoomId.value = roomId;
        isSearching.value = false;
        return;
      }

      // 2. No one is waiting. Create our own room and wait.
      final newRoomId = const Uuid().v4();
      final insertResponse = await _supabase
          .from('random_chat_queue')
          .insert({
            'user_id': userId,
            'room_id': newRoomId,
          })
          .select()
          .single();

      final queueId = insertResponse['id'];

      // 3. Subscribe to our queue record to see when someone matches with us
      _queueSubscription = _supabase
          .channel('public:random_chat_queue:id=$queueId')
          .onPostgresChanges(
            event: PostgresChangeEvent.update,
            schema: 'public',
            table: 'random_chat_queue',
            filter: PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'id',
              value: queueId,
            ),
            callback: (PostgresChangePayload payload) {
              final newRecord = payload.newRecord;
              if (newRecord != null && newRecord['matched_user_id'] != null) {
                // Someone joined our room!
                statusMessage.value = 'Someone joined!';
                matchedRoomId.value = newRoomId;
                isSearching.value = false;
                _queueSubscription?.unsubscribe();
              }
            },
          )
          .subscribe();

    } catch (e) {
      statusMessage.value = 'Error: Make sure random_chat_queue table exists in Supabase.';
      isSearching.value = false;
      print('Random chat error: $e');
      
      // FALLBACK FOR DEMO: If table doesn't exist, just mock a match after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        if (isSearching.value) {
          statusMessage.value = 'Demo Match found!';
          matchedRoomId.value = const Uuid().v4();
          isSearching.value = false;
        }
      });
    }
  }

  void _cancelSearch() {
    _queueSubscription?.unsubscribe();
    isSearching.value = false;
    statusMessage.value = 'Tap to start searching';
    
    // Ideally we should delete our queue record from Supabase if we cancel
  }
  
  void endCall() {
    matchedRoomId.value = '';
    statusMessage.value = 'Tap to start searching';
  }
}
