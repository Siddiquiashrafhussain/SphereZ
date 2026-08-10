import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sphere/features/app_store/controllers/post_controller.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _contentController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  String? _mediaPath;
  bool _isPosting = false;
  bool _isVideo = false;

  Future<void> _pickMedia(ImageSource source, {bool isVideo = false}) async {
    try {
      final XFile? pickedFile = isVideo
          ? await _picker.pickVideo(source: source)
          : await _picker.pickImage(source: source);

      if (pickedFile != null) {
        setState(() {
          _mediaPath = pickedFile.path;
          _isVideo = isVideo;
        });
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick media');
    }
  }

  void _createPost() {
    if (_contentController.text.trim().isEmpty && _mediaPath == null) {
      Get.snackbar('Oops', 'Post cannot be empty', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    setState(() {
      _isPosting = true;
    });

    // Add to PostController
    PostController.instance.addPost(
      _contentController.text.trim(),
      _mediaPath,
      isVideo: _isVideo,
    );

    // Give a slight delay for better UX
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isPosting = false;
        });
        Get.back();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: textColor),
          onPressed: () => Get.back(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: ElevatedButton(
              onPressed: _isPosting ? null : _createPost,
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? SColors.white : SColors.black,
                foregroundColor: isDark ? SColors.black : SColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                elevation: 0,
              ),
              child: _isPosting
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        color: isDark ? SColors.black : SColors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text('Post', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Focus: Image/Video Area
                    if (_mediaPath != null)
                      Stack(
                        children: [
                          AspectRatio(
                            aspectRatio: 1,
                            child: Container(
                              width: double.infinity,
                              color: isDark ? Colors.black : Colors.grey.shade200,
                              child: _isVideo
                                  ? const Center(
                                      child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 64),
                                    )
                                  : (kIsWeb
                                      ? Image.network(
                                          _mediaPath!,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        )
                                      : Image.file(
                                          File(_mediaPath!),
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                        )),
                            ),
                          ),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  _mediaPath = null;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      AspectRatio(
                        aspectRatio: 1,
                        child: InkWell(
                          onTap: () => _pickMedia(ImageSource.gallery),
                          child: Container(
                            width: double.infinity,
                            color: isDark ? Colors.white12 : Colors.grey.shade200,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate_outlined, size: 64, color: isDark ? Colors.grey[400] : Colors.grey[600]),
                                const SizedBox(height: 16),
                                Text(
                                  "Tap to add a photo or video",
                                  style: TextStyle(
                                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    
                    const Divider(height: 1, thickness: 1),

                    // Caption Area Below
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white24 : const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Image.network(
                              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150',
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: _contentController,
                              maxLines: null,
                              maxLength: 280,
                              style: TextStyle(color: textColor, fontSize: 16),
                              decoration: InputDecoration(
                                hintText: "Write a caption...",
                                hintStyle: TextStyle(
                                  color: isDark ? Colors.grey[600] : Colors.grey[500],
                                  fontSize: 16,
                                ),
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                                counterText: "",
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Action Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: isDark ? Colors.white24 : Colors.grey.shade300,
                  ),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.image_outlined, color: textColor),
                    onPressed: () => _pickMedia(ImageSource.gallery),
                    splashRadius: 24,
                  ),
                  IconButton(
                    icon: Icon(Icons.video_library_outlined, color: textColor),
                    onPressed: () => _pickMedia(ImageSource.gallery, isVideo: true),
                    splashRadius: 24,
                  ),
                  IconButton(
                    icon: Icon(Icons.camera_alt_outlined, color: textColor),
                    onPressed: () => _pickMedia(ImageSource.camera),
                    splashRadius: 24,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
