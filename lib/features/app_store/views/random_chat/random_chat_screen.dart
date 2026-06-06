import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:sphere/features/app_store/controllers/random_chat_controller.dart';
import 'package:sphere/features/app_store/controllers/live_stream_controller.dart';

class RandomChatScreen extends StatefulWidget {
  const RandomChatScreen({super.key});

  @override
  State<RandomChatScreen> createState() => _RandomChatScreenState();
}

class _RandomChatScreenState extends State<RandomChatScreen> {
  final RandomChatController _controller = Get.put(RandomChatController());
  final LiveStreamController _liveController = Get.find<LiveStreamController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        // If we are matched with a room, show the Zego Video Call UI
        if (_controller.matchedRoomId.value.isNotEmpty) {
          return SafeArea(
            child: ZegoUIKitPrebuiltCall(
              appID: _liveController.zegoAppID,
              appSign: _liveController.zegoAppSign,
              userID: _liveController.currentUserId,
              userName: _liveController.currentUserName,
              callID: _controller.matchedRoomId.value,
              config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
              events: ZegoUIKitPrebuiltCallEvents(
                onCallEnd: (event, defaultAction) {
                  _controller.endCall();
                  defaultAction.call();
                },
              ),
            ),
          );
        }

        // Otherwise show the "Searching" UI
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.people_alt,
                color: Colors.white54,
                size: 80,
              ),
              const SizedBox(height: 24),
              Text(
                _controller.statusMessage.value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 40),
              if (_controller.isSearching.value)
                const CircularProgressIndicator(color: Color(0xFF0095F6))
              else
                ElevatedButton(
                  onPressed: _controller.startSearch,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0095F6),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Start Random Chat',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                
              const SizedBox(height: 16),
              if (!_controller.isSearching.value)
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Go Back', style: TextStyle(color: Colors.white54)),
                )
            ],
          ),
        );
      }),
    );
  }
}
