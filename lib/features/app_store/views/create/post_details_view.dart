import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class PostDetailsView extends StatefulWidget {
  final List<AssetEntity> selectedMedia;
  final Function(List<AssetEntity>) onNext;
  final Function(String) onPost;
  final VoidCallback onBack;

  const PostDetailsView({
    super.key, 
    required this.selectedMedia, 
    required this.onNext, 
    required this.onPost, 
    required this.onBack,
  });

  @override
  State<PostDetailsView> createState() => _PostDetailsViewState();
}

class _PostDetailsViewState extends State<PostDetailsView> {
  final TextEditingController _captionController = TextEditingController();
  bool _shareToFacebook = false;
  bool _shareToTwitter = false;
  bool _turnOffCommenting = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF262626), width: 1)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: widget.onBack,
                    child: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  ),
                  const Text(
                    'New post',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      widget.onPost(_captionController.text.trim());
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade600,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Share',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Caption Area
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: BoxDecoration(
                              color: const Color(0xFF262626),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.5),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: widget.selectedMedia.isNotEmpty
                                ? AssetEntityImage(
                                    widget.selectedMedia.first,
                                    isOriginal: false,
                                    thumbnailSize: const ThumbnailSize.square(200),
                                    fit: BoxFit.cover,
                                  )
                                : const Icon(Icons.image, color: Colors.white54),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: _captionController,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              style: const TextStyle(color: Colors.white, fontSize: 16),
                              decoration: const InputDecoration(
                                hintText: 'Write a caption...',
                                hintStyle: TextStyle(color: Colors.white38, fontSize: 16),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const Divider(color: Color(0xFF262626), height: 1, thickness: 1),
                    
                    // Action Menu
                    _buildActionRow('Tag people', Icons.person_add_outlined),
                    _buildActionRow('Add location', Icons.location_on_outlined),
                    _buildActionRow('Add music', Icons.music_note_outlined),
                    
                    const Divider(color: Color(0xFF262626), height: 1, thickness: 1),
                    
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
                      child: Text(
                        'Share to',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    
                    _buildToggleRow('Facebook', _shareToFacebook, (val) {
                      setState(() {
                        _shareToFacebook = val;
                      });
                    }),
                    _buildToggleRow('Twitter', _shareToTwitter, (val) {
                      setState(() {
                        _shareToTwitter = val;
                      });
                    }),
                    
                    const SizedBox(height: 16),
                    const Divider(color: Color(0xFF262626), height: 1, thickness: 1),
                    const SizedBox(height: 16),
                    
                    _buildToggleRow('Turn off commenting', _turnOffCommenting, (val) {
                      setState(() {
                        _turnOffCommenting = val;
                      });
                    }),
                    
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionRow(String title, IconData icon) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // Feature coming soon
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.white, size: 24),
                  const SizedBox(width: 16),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.chevron_right, color: Colors.white54, size: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleRow(String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeColor: Colors.blue.shade500,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
