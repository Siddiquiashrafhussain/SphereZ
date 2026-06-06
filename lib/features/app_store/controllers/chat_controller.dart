import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sphere/data/chat/chat_repository.dart';
import 'package:sphere/features/app_store/models/message_model.dart';

class ChatController extends GetxController {
  static ChatController get instance => Get.find();

  final _chatRepository = Get.put(ChatRepository());
  final _supabase = Supabase.instance.client;
  
  // State
  final RxList<MessageModel> messages = <MessageModel>[].obs;
  final RxBool isLoading = false.obs;
  
  RealtimeChannel? _realtimeChannel;

  String? get currentUserId => _supabase.auth.currentUser?.id;

  @override
  void onClose() {
    _realtimeChannel?.unsubscribe();
    super.onClose();
  }

  void loadChat(String chatId) async {
    try {
      isLoading.value = true;
      messages.clear();
      
      // Fetch history
      final history = await _chatRepository.fetchMessages(chatId);
      messages.assignAll(history);

      // Subscribe to new incoming messages
      _realtimeChannel?.unsubscribe();
      _realtimeChannel = _chatRepository.subscribeToInserts(chatId, (newMessage) {
        // Prevent duplicate local messages if we already added it optimistically
        if (!messages.any((m) => m.id == newMessage.id)) {
          messages.add(newMessage);
        }
      });
      
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendMessage(String chatId, String text) async {
    if (text.trim().isEmpty) return;
    if (currentUserId == null) return; // User must be logged in

    final tempId = DateTime.now().millisecondsSinceEpoch.toString();
    
    final newMessage = MessageModel(
      id: tempId, // Temporary ID for optimistic UI
      chatId: chatId,
      senderId: currentUserId!,
      text: text.trim(),
      createdAt: DateTime.now(),
    );

    // Optimistic UI update
    messages.add(newMessage);

    try {
      // Send to Supabase
      await _chatRepository.sendMessage(newMessage);
    } catch (e) {
      print('Error sending message: $e');
      messages.removeWhere((m) => m.id == tempId); // Revert on failure
    }
  }
}
