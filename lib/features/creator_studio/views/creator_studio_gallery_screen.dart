import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

import 'creator_studio_details_screen.dart';

class CreatorStudioGalleryScreen extends StatefulWidget {
  final Widget tabsScroller;

  const CreatorStudioGalleryScreen({super.key, required this.tabsScroller});

  @override
  State<CreatorStudioGalleryScreen> createState() => _CreatorStudioGalleryScreenState();
}

class _CreatorStudioGalleryScreenState extends State<CreatorStudioGalleryScreen> {
  List<AssetEntity> _videoList = [];
  AssetEntity? _selectedVideo;
  bool _hasPermission = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _requestPermissionsAndFetchVideos();
  }

  Future<void> _requestPermissionsAndFetchVideos() async {
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    if (ps.isAuth) {
      setState(() {
        _hasPermission = true;
      });
      await _fetchVideos();
    } else {
      setState(() {
        _hasPermission = false;
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchVideos() async {
    final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.video,
    );

    if (albums.isNotEmpty) {
      final AssetPathEntity recentAlbum = albums.first;
      final int assetCount = await recentAlbum.assetCountAsync;

      final List<AssetEntity> videos = await recentAlbum.getAssetListRange(
        start: 0,
        end: assetCount,
      );

      setState(() {
        _videoList = videos;
        if (videos.isNotEmpty) {
          _selectedVideo = videos.first;
        }
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _formatDuration(int seconds) {
    final int minutes = seconds ~/ 60;
    final int remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _onVideoSelected(AssetEntity video) {
    setState(() {
      _selectedVideo = video;
    });
  }

  void _onNext() {
    if (_selectedVideo != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CreatorStudioDetailsScreen(selectedVideo: _selectedVideo!),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a video first')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.black,
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 64), // Space for AppBar
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Camera Roll',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  'Select the clips for your next editorial story.\nEvery frame tells a unique narrative in the Digital Atelier.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF262626),
                                    borderRadius: BorderRadius.circular(9999),
                                  ),
                                  child: const Text(
                                    'VIDEOS',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 18),
                              ],
                            ),
                          ),
                          _buildGrid(),
                          const SizedBox(height: 100), // padding for bottom nav
                        ],
                      ),
                    ),
                  ),
                ),
                // Tabs Scroller at the bottom
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: widget.tabsScroller,
                ),
              ],
            ),
            // Top Bar Overlay with Blur
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.80),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Creator Studio',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: _onNext,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                            child: Text(
                              'Next',
                              style: TextStyle(
                                color: Colors.blue.shade400,
                                fontSize: 14,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    if (_isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (!_hasPermission) {
      return SizedBox(
        height: 200,
        child: Center(
          child: GestureDetector(
            onTap: () async {
              await PhotoManager.openSetting();
            },
            child: const Text(
              'Allow permissions to view videos',
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      );
    }

    // Grid layout with 3 columns
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
        childAspectRatio: 0.8, // Slightly taller than square
      ),
      itemCount: _videoList.length + 1, // +1 for the Camera button
      itemBuilder: (context, index) {
        if (index == 0) {
          // Camera Button
          return GestureDetector(
            onTap: () {
              // Open standard camera view if desired, or skip
            },
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF262626),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF333333),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: const Icon(Icons.videocam, color: Colors.white70, size: 28),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'CAMERA',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final video = _videoList[index - 1];
        final isSelected = _selectedVideo == video;
        return GestureDetector(
          onTap: () => _onVideoSelected(video),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AssetEntityImage(
                video,
                isOriginal: false,
                thumbnailSize: const ThumbnailSize.square(300),
                fit: BoxFit.cover,
              ),
              if (isSelected)
                Container(
                  color: Colors.blue.withOpacity(0.3),
                  child: const Center(
                    child: Icon(Icons.check_circle, color: Colors.white, size: 32),
                  ),
                ),
              Positioned(
                bottom: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.60),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _formatDuration(video.duration),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
