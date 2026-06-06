import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class PostGalleryView extends StatefulWidget {
  final Function(List<AssetEntity>) onNext;
  final Widget tabsScroller;

  const PostGalleryView({super.key, required this.onNext, required this.tabsScroller});

  @override
  State<PostGalleryView> createState() => _PostGalleryViewState();
}

class _PostGalleryViewState extends State<PostGalleryView> {
  List<AssetEntity> _mediaList = [];
  List<AssetEntity> _selectedMedia = [];
  bool _isMultipleSelection = false;
  bool _hasPermission = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _requestPermissionsAndFetchMedia();
  }

  Future<void> _requestPermissionsAndFetchMedia() async {
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    if (ps.isAuth) {
      setState(() {
        _hasPermission = true;
      });
      await _fetchMedia();
    } else {
      setState(() {
        _hasPermission = false;
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchMedia() async {
    final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.image,
    );

    if (albums.isNotEmpty) {
      final AssetPathEntity recentAlbum = albums.first;
      final int assetCount = await recentAlbum.assetCountAsync;
      
      final List<AssetEntity> media = await recentAlbum.getAssetListRange(
        start: 0,
        end: assetCount,
      );

      setState(() {
        _mediaList = media;
        if (_mediaList.isNotEmpty) {
          _selectedMedia = [_mediaList.first];
        }
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _toggleSelection(AssetEntity media) {
    setState(() {
      if (_isMultipleSelection) {
        if (_selectedMedia.contains(media)) {
          _selectedMedia.remove(media);
          if (_selectedMedia.isEmpty && _mediaList.isNotEmpty) {
             _selectedMedia = [_mediaList.first];
          }
        } else {
          if (_selectedMedia.length < 10) {
            _selectedMedia.add(media);
          }
        }
      } else {
        _selectedMedia = [media];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        color: const Color(0xFF121212),
        child: const Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (!_hasPermission) {
      return Container(
        color: const Color(0xFF121212),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.close, color: Colors.white, size: 28),
                        SizedBox(width: 24),
                        Text(
                          'New post',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Next',
                      style: TextStyle(
                        color: Colors.blue.shade400,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Post photos from your phone\non Instagram',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        'Post photos you took with your phone on Instagram, automatically save your edited photos to your gallery, and more.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () async {
                        await PhotoManager.openSetting();
                      },
                      child: Text(
                        'Turn on',
                        style: TextStyle(
                          color: Colors.blue.shade400,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Recents Bar Placeholder
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                alignment: Alignment.centerLeft,
                child: const Row(
                  children: [
                    Text(
                      'Recents',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
                  ],
                ),
              ),
              
              // Dummy Camera block
              Padding(
                padding: const EdgeInsets.only(left: 1, bottom: 60),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 100,
                    height: 100,
                    color: const Color(0xFF262626),
                    child: const Center(
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 30),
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
        ),
      );
    }

    return Container(
      color: const Color(0xFF121212),
      child: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                           // could handle close
                        },
                        child: const Icon(Icons.close, color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 24),
                      const Text(
                        'New post',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      if (_selectedMedia.isNotEmpty) {
                        widget.onNext(_selectedMedia);
                      }
                    },
                    child: Text(
                      'Next',
                      style: TextStyle(
                        color: Colors.blue.shade400,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Main Preview Image (Top Half)
            Expanded(
              flex: 4,
              child: Container(
                color: Colors.black,
                width: double.infinity,
                child: _selectedMedia.isNotEmpty
                    ? AssetEntityImage(
                        _selectedMedia.last,
                        isOriginal: false,
                        fit: BoxFit.cover,
                        thumbnailSize: const ThumbnailSize.square(500),
                      )
                    : const Center(child: Text('No Image Selected', style: TextStyle(color: Colors.white))),
              ),
            ),

            // Sub Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Text(
                        'Recents',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
                    ],
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isMultipleSelection = !_isMultipleSelection;
                            if (!_isMultipleSelection && _selectedMedia.length > 1) {
                              _selectedMedia = [_selectedMedia.last];
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _isMultipleSelection ? Colors.blue : const Color(0xFF262626),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.content_copy, 
                            color: _isMultipleSelection ? Colors.white : Colors.white70, 
                            size: 16
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFF262626),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white70, size: 16),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Grid (Bottom Half)
            Expanded(
              flex: 5,
              child: GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 1,
                  mainAxisSpacing: 1,
                ),
                itemCount: _mediaList.length,
                itemBuilder: (context, index) {
                  final media = _mediaList[index];
                  final isSelected = _selectedMedia.contains(media);
                  final selectionIndex = _selectedMedia.indexOf(media) + 1;

                  return GestureDetector(
                    onTap: () => _toggleSelection(media),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AssetEntityImage(
                          media,
                          isOriginal: false,
                          thumbnailSize: const ThumbnailSize.square(200),
                          fit: BoxFit.cover,
                        ),
                        if (isSelected)
                          Container(color: Colors.white.withOpacity(0.3)),
                        if (_isMultipleSelection)
                          Positioned(
                            top: 6,
                            right: 6,
                            child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.blue : Colors.black26,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: isSelected
                                    ? Text(
                                        '$selectionIndex',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : null,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Tabs Scroller at the bottom
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              child: widget.tabsScroller,
            ),
          ],
        ),
      ),
    );
  }
}
