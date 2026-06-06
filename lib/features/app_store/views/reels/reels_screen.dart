import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/reels/widgets/reel_player.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';

class ReelsScreen extends StatelessWidget {
  ReelsScreen({super.key});

  final List<String> dummyVideoUrls = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            scrollDirection: Axis.vertical,
            itemCount: dummyVideoUrls.length,
            itemBuilder: (context, index) {
              return Stack(
            fit: StackFit.expand,
            children: [
              ReelPlayer(videoUrl: dummyVideoUrls[index]),
              // Overlay UI
              Positioned(
                bottom: 20,
                left: 16,
                right: 80,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '@creator_name',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This is an amazing reel! #trending #sphere',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 20,
                right: 16,
                child: Column(
                  children: [
                    _buildIcon(Icons.favorite_border, '1.2K'),
                    _buildIcon(Icons.comment_outlined, '45'),
                    GestureDetector(
                      onTap: () async {
                        const shareContent = 'Check out this amazing reel on Sphere!';
                        try {
                          await Share.share(shareContent);
                        } catch (e) {
                          await Clipboard.setData(const ClipboardData(text: shareContent));
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Link copied to clipboard!')),
                            );
                          }
                        }
                      },
                      child: _buildIcon(Icons.share_outlined, 'Share'),
                    ),
                    _buildIcon(Icons.more_vert, ''),
                  ],
                ),
              ),
            ],
          );
            },
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            left: 16,
            child: GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 35),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
          ]
        ],
      ),
    );
  }
}
