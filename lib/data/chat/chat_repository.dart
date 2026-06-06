import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sphere/features/app_store/models/message_model.dart';
import 'dart:async';

class ChatRepository extends GetxController {
  static ChatRepository get instance => Get.find();

  final _supabase = Supabase.instance.client;

  /// Fetches previous messages for a specific chat
  Future<List<MessageModel>> fetchMessages(String chatId) async {
    try {
      final response = await _supabase
          .from('messages')
          .select()
          .eq('chat_id', chatId)
          .order('created_at', ascending: true);

      return (response as List).map((msg) => MessageModel.fromMap(msg)).toList();
    } catch (e) {
      throw 'Error fetching messages: $e';
    }
  }

  /// Sends a new message to the database
  Future<void> sendMessage(MessageModel message) async {
    try {
      await _supabase.from('messages').insert(message.toJson());
    } catch (e) {
      throw 'Error sending message: $e';
    }
  }

  /// Subscribes to realtime updates for a specific chat
  StreamSubscription<List<Map<String, dynamic>>> subscribeToMessages(String chatId, Function(MessageModel) onNewMessage) {
    return _supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('chat_id', chatId)
        .order('created_at')
        .listen((List<Map<String, dynamic>> data) {
          if (data.isNotEmpty) {
            // We usually just want the latest message, but stream returns the whole set. 
            // In a real app we might diff or rely on the stream to update the whole list.
            // For now we map them all and let controller handle it.
            // Alternatively, use Supabase Realtime channel for INSERT events.
          }
        });
  }
  
  /// Subscribes via channel for pure INSERTS (more efficient for appending to UI)
  RealtimeChannel subscribeToInserts(String chatId, Function(MessageModel) onNewMessage) {
    final channel = _supabase.channel('public:messages:chat_id=$chatId');
    channel.onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: 'messages',
      filter: PostgresChangeFilter(
        type: PostgresChangeFilterType.eq,
        column: 'chat_id',
        value: chatId,
      ),
      callback: (PostgresChangePayload payload) {
        final newRecord = payload.newRecord;
        if (newRecord != null) {
          onNewMessage(MessageModel.fromMap(newRecord));
        }
      },
    ).subscribe();
    
    return channel;
  }
}
