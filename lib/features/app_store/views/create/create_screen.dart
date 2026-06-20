import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'media_preview_screen.dart';
import 'package:sphere/features/app_store/controllers/live_stream_controller.dart';
import 'package:sphere/features/app_store/views/live/live_details_screen.dart';
import 'package:sphere/features/creator_studio/views/creator_studio_gallery_screen.dart';
import 'post_flow_container.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  _CreateScreenState createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 2; // Default to STORY
  final List<String> _tabs = ['POST', 'REEL', 'STORY', 'VIDEO', 'LIVE'];

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  int _selectedCameraIndex = 0;
  bool _isCameraInitialized = false;
  bool _isRecording = false;

  bool _hasCameraError = false;
  String _cameraErrorMessage = '';
  bool _isPermissionGranted = false;

  // Professional Features
  bool _isDemoMode = false;
  double _zoomLevel = 1.0;
  double _beautyLevel = 0.6;
  String _flashMode = 'OFF'; // 'OFF', 'ON', 'AUTO'
  double _speedMultiplier = 1.0; // 0.5, 1.0, 2.0, 3.0
  int _maxDuration = 15; // default 15s for Reels/Stories
  
  // Recording progress
  Timer? _recordingTimer;
  int _recordedSeconds = 0;

  // Mock songs
  final List<Map<String, String>> _mockSongs = [
    {'title': 'Spark', 'artist': 'Neon Future', 'duration': '03:15', 'genre': 'Electro'},
    {'title': 'Driftwood', 'artist': 'Ocean Breeze', 'duration': '02:45', 'genre': 'Acoustic'},
    {'title': 'Cyber City', 'artist': 'SynthWave', 'duration': '04:10', 'genre': 'Synthpop'},
    {'title': 'Sunset Blvd', 'artist': 'Lofi Dreamer', 'duration': '02:15', 'genre': 'Lofi Chill'},
    {'title': 'Adrenaline', 'artist': 'HyperBeat', 'duration': '03:02', 'genre': 'Rock'},
    {'title': 'Nebula', 'artist': 'Stellar', 'duration': '05:22', 'genre': 'Space Ambient'},
  ];
  Map<String, String>? _selectedSong;
  bool _isSongPlaying = false;

  // Live Setup
  final TextEditingController _liveTitleController = TextEditingController(text: 'My Ultimate Live Stream! 🚀');
  String _selectedLiveCategory = 'Gaming';
  bool _isLiveStarting = false;
  int _liveCountdown = 3;
  Timer? _liveCountdownTimer;

  int _selectedFilterIndex = 0; // 0 is NORMAL

  final List<String> _filterNames = ['NORMAL', 'CLARENDON', 'GINGHAM', 'MOON', 'LARK', 'CYBER', 'GLOW'];

  // Basic ColorMatrix filters
  final List<List<double>> _filters = [
    // 0: NORMAL
    [
      1, 0, 0, 0, 0,
      0, 1, 0, 0, 0,
      0, 0, 1, 0, 0,
      0, 0, 0, 1, 0,
    ],
    // 1: CLARENDON (increased contrast and saturation, slightly cool shadow)
    [
      1.2, 0.1, 0.1, 0, 20,
      0.1, 1.2, 0.1, 0, 20,
      0.1, 0.1, 1.2, 0, 30,
      0, 0, 0, 1, 0,
    ],
    // 2: GINGHAM (Vintage washed out)
    [
      1.1, 0, 0, 0, 10,
      0, 1.1, 0, 0, 10,
      0, 0, 1.1, 0, 10,
      0, 0, 0, 1, 0,
    ],
    // 3: MOON (B&W High Contrast)
    [
      0.299, 0.587, 0.114, 0, 0,
      0.299, 0.587, 0.114, 0, 0,
      0.299, 0.587, 0.114, 0, 0,
      0, 0, 0, 1, 0,
    ],
    // 4: LARK (Desaturated reds, increased blues/greens)
    [
      0.8, 0, 0, 0, 0,
      0, 1.2, 0, 0, 0,
      0, 0, 1.2, 0, 0,
      0, 0, 0, 1, 0,
    ],
    // 5: CYBER (Cool Tint)
    [
      0.8, 0, 0, 0, 0,
      0, 1.0, 0, 0, 0,
      0, 0, 1.5, 0, 0,
      0, 0, 0, 1, 0,
    ],
    // 6: GLOW (High Saturation)
    [
      1.5, 0, 0, 0, 0,
      0, 1.5, 0, 0, 0,
      0, 0, 1.5, 0, 0,
      0, 0, 0, 1, 0,
    ],
  ];

  // Shifting background gradients for high-fidelity Mock Mode
  final List<List<Color>> _mockGradients = [
    [const Color(0xFF0F2027), const Color(0xFF203A43), const Color(0xFF2C5364)],
    [const Color(0xFF130CB7), const Color(0xFF52E5E7)],
    [const Color(0xFFEE0979), const Color(0xFFFF6A00)],
    [const Color(0xFF00c6ff), const Color(0xFF0072ff)],
    [const Color(0xFFF09819), const Color(0xFFEDDE5D)],
    [const Color(0xFF8E2DE2), const Color(0xFF4A00E0)],
    [const Color(0xFF3A1C71), const Color(0xFFD76D77), const Color(0xFFFFAF7B)],
  ];

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  Future<void> _initializeCamera() async {
    try {
      // Request camera & microphone permissions
      Map<Permission, PermissionStatus> statuses = await [
        Permission.camera,
        Permission.microphone,
      ].request();

      if (statuses[Permission.camera]!.isGranted) {
        setState(() {
          _isPermissionGranted = true;
        });

        _cameras = await availableCameras();
        if (_cameras != null && _cameras!.isNotEmpty) {
          _selectedCameraIndex = 0;
          await _setupCameraController();
        } else {
          // No camera hardware -> fall back to Demo Mode
          setState(() {
            _isDemoMode = true;
            _isCameraInitialized = false;
          });
        }
      } else {
        // Permission denied -> fall back to Demo Mode with a warning
        setState(() {
          _isDemoMode = true;
          _isCameraInitialized = false;
        });
      }
    } catch (e) {
      // General error -> fall back to Demo Mode
      setState(() {
        _isDemoMode = true;
        _isCameraInitialized = false;
      });
      debugPrint("Error initializing camera: $e");
    }
  }

  Future<void> _setupCameraController() async {
    if (_cameras == null || _cameras!.isEmpty) return;

    final camera = _cameras![_selectedCameraIndex];
    _cameraController = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: true,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );

    try {
      await _cameraController!.initialize();
      if (mounted) {
        setState(() {
          _isCameraInitialized = true;
        });
      }
    } catch (e) {
      debugPrint("Error setting up camera controller: $e");
      setState(() {
        _isDemoMode = true;
        _isCameraInitialized = false;
      });
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _recordingTimer?.cancel();
    _liveCountdownTimer?.cancel();
    _pulseController.dispose();
    _liveTitleController.dispose();
    super.dispose();
  }

  Future<void> _flipCamera() async {
    if (_isDemoMode) {
      // In demo mode, flip shifts the mock screen background seeds
      setState(() {
        _selectedCameraIndex = (_selectedCameraIndex + 1) % 3;
      });
      return;
    }

    if (_cameras == null || _cameras!.length < 2) return;

    setState(() {
      _isCameraInitialized = false;
    });

    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
    await _setupCameraController();
  }

  // Flash controls
  void _toggleFlash() {
    setState(() {
      if (_flashMode == 'OFF') {
        _flashMode = 'ON';
        _cameraController?.setFlashMode(FlashMode.torch);
      } else if (_flashMode == 'ON') {
        _flashMode = 'AUTO';
        _cameraController?.setFlashMode(FlashMode.auto);
      } else {
        _flashMode = 'OFF';
        _cameraController?.setFlashMode(FlashMode.off);
      }
    });
  }

  // Zoom controls
  void _setZoom(double level) {
    setState(() {
      _zoomLevel = level;
    });
    _cameraController?.setZoomLevel(level);
  }

  // Recording Timer
  void _startTimer() {
    _recordedSeconds = 0;
    _recordingTimer?.cancel();
    _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _recordedSeconds++;
        if (_recordedSeconds >= _maxDuration) {
          _stopVideoRecording();
        }
      });
    });
  }

  void _stopTimer() {
    _recordingTimer?.cancel();
    _recordingTimer = null;
  }

  Future<void> _captureMedia() async {
    if (_tabs[_selectedTabIndex] == 'LIVE') return;

    // Trigger feedback sound/visual
    if (!_isDemoMode && _isCameraInitialized && _cameraController != null) {
      try {
        final XFile file = await _cameraController!.takePicture();
        _navigateToPreview(file, false);
      } catch (e) {
        debugPrint("Error taking picture: $e");
      }
    } else {
      // DEMO MODE: Generate a mock image from unsplash seed based on filters
      final String mockUrl = 'https://picsum.photos/seed/capture_${_selectedFilterIndex}_${_selectedCameraIndex}/1080/1920';
      _navigateToPreview(XFile(mockUrl), false);
    }
  }

  Future<void> _startVideoRecording() async {
    if (_isRecording) return;

    setState(() {
      _isRecording = true;
    });
    _startTimer();

    if (!_isDemoMode && _isCameraInitialized && _cameraController != null) {
      try {
        await _cameraController!.startVideoRecording();
      } catch (e) {
        debugPrint("Error starting video recording: $e");
      }
    }
  }

  Future<void> _stopVideoRecording() async {
    if (!_isRecording) return;

    _stopTimer();
    setState(() {
      _isRecording = false;
    });

    if (!_isDemoMode && _isCameraInitialized && _cameraController != null) {
      try {
        final XFile file = await _cameraController!.stopVideoRecording();
        _navigateToPreview(file, true);
      } catch (e) {
        debugPrint("Error stopping video recording: $e");
      }
    } else {
      // DEMO MODE: loop random stock video URL
      const String mockVideo = 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
      _navigateToPreview(XFile(mockVideo), true);
    }
  }

  Future<void> _pickFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? media = await picker.pickMedia();

    if (media != null) {
      final String path = media.path.toLowerCase();
      final bool isVideo = path.endsWith('.mp4') || path.endsWith('.mov') || path.endsWith('.avi');
      _navigateToPreview(media, isVideo);
    }
  }

  void _navigateToPreview(XFile file, bool isVideo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MediaPreviewScreen(
          file: file,
          isVideo: isVideo,
          appliedFilterIndex: _selectedFilterIndex,
          selectedSong: _selectedSong,
        ),
      ),
    );
  }

  // Audio Selection Sheet
  void _showMusicSelectorSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.75,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A).withOpacity(0.85),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                  border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 48,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Search Music',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withOpacity(0.1)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: const TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Search songs, artists, genres...',
                          hintStyle: TextStyle(color: Colors.white30),
                          border: InputBorder.none,
                          icon: Icon(Icons.search, color: Colors.white54),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'TRENDING SONGS',
                      style: TextStyle(
                        color: Color(0xFF38BDF8),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _mockSongs.length,
                        itemBuilder: (context, index) {
                          final song = _mockSongs[index];
                          final isSelected = _selectedSong != null && _selectedSong!['title'] == song['title'];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isSelected ? const Color(0xFFF43F5E).withOpacity(0.4) : Colors.transparent,
                                width: 1,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              leading: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.pink.shade400, Colors.orange.shade400],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.music_note_rounded, color: Colors.white, size: 28),
                              ),
                              title: Text(
                                song['title']!,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                '${song['artist']} • ${song['genre']}',
                                style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 13),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    song['duration']!,
                                    style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12),
                                  ),
                                  const SizedBox(width: 12),
                                  IconButton(
                                    icon: Icon(
                                      isSelected && _isSongPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                                      color: isSelected ? const Color(0xFFF43F5E) : Colors.white54,
                                      size: 32,
                                    ),
                                    onPressed: () {
                                      setModalState(() {
                                        if (isSelected) {
                                          _isSongPlaying = !_isSongPlaying;
                                        } else {
                                          _selectedSong = song;
                                          _isSongPlaying = true;
                                        }
                                      });
                                      setState(() {});
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF43F5E),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          'Apply Song',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Go Live sequence
  void _triggerGoLive() {
    if (_isLiveStarting) return;

    setState(() {
      _isLiveStarting = true;
      _liveCountdown = 3;
    });

    _liveCountdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_liveCountdown > 1) {
          _liveCountdown--;
        } else {
          timer.cancel();
          _isLiveStarting = false;
          _launchZegoLiveSession();
        }
      });
    });
  }

  void _launchZegoLiveSession() {
    final liveController = Get.put(LiveStreamController());
    final String generatedRoomId = 'live_${const Uuid().v4().substring(0, 8)}';
    
    liveController.startLiveStream(generatedRoomId);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LiveDetailsScreen(videoId: generatedRoomId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = _tabs[_selectedTabIndex];

    if (currentTab == 'POST') {
      return Scaffold(
        backgroundColor: Colors.black,
        body: PostFlowContainer(
          tabsScroller: _buildTabsScroller(),
          onCancel: () {
            setState(() {
              _selectedTabIndex = 2; // Default back to STORY on cancel
            });
          },
        ),
      );
    }

    if (currentTab == 'VIDEO') {
      return Scaffold(
        backgroundColor: Colors.black,
        body: CreatorStudioGalleryScreen(
          tabsScroller: _buildTabsScroller(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: false,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. BACKSTAGE / VIEWPORT LAYER
          _buildViewportLayer(),

          // 2. GRADIENT OVERLAYS
          _buildGradientOverlays(),

          // 3. FLOATERS AND HUD CONTROLS
          if (!_isLiveStarting) ...[
            _buildTopHud(),
            _buildRightActionHud(),
            _buildActiveMusicBadge(),
            _buildBottomControlsPanel(currentTab),
          ],

          // 4. GO LIVE COUNTDOWN OVERLAY
          if (_isLiveStarting) _buildGoLiveCountdownOverlay(),
        ],
      ),
    );
  }

  Widget _buildViewportLayer() {
    final List<Color> currentDemoColors = _mockGradients[_selectedFilterIndex % _mockGradients.length];

    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) return;
        if (details.primaryVelocity! < 0) {
          // Swipe Left
          setState(() {
            _selectedFilterIndex = (_selectedFilterIndex + 1) % _filters.length;
          });
        } else if (details.primaryVelocity! > 0) {
          // Swipe Right
          setState(() {
            _selectedFilterIndex = _selectedFilterIndex > 0 ? _selectedFilterIndex - 1 : _filters.length - 1;
          });
        }
      },
      child: Container(
        color: Colors.black,
        child: _isDemoMode
            ? AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: currentDemoColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: ColorFiltered(
                  colorFilter: ColorFilter.matrix(_filters[_selectedFilterIndex]),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Abstract demo details
                      Center(
                        child: AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Opacity(
                              opacity: 0.2 + (_pulseController.value * 0.3),
                              child: Transform.scale(
                                scale: 1.0 + (_pulseController.value * 0.1),
                                child: Container(
                                  width: 240,
                                  height: 240,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 4),
                                  ),
                                  child: const Center(
                                    child: Icon(Icons.rocket_launch, color: Colors.white, size: 80),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const Positioned(
                        bottom: 340,
                        left: 0,
                        right: 0,
                        child: Column(
                          children: [
                            Text(
                              'DEMO ACTIVE',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 3,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Swipe left/right to shift filters',
                              style: TextStyle(color: Colors.white38, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : (_isCameraInitialized && _cameraController != null)
                ? SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: _cameraController!.value.previewSize?.height ?? 1,
                        height: _cameraController!.value.previewSize?.width ?? 1,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          child: ColorFiltered(
                            colorFilter: ColorFilter.matrix(_filters[_selectedFilterIndex]),
                            child: CameraPreview(_cameraController!),
                          ),
                        ),
                      ),
                    ),
                  )
                : const Center(child: CircularProgressIndicator(color: Colors.white)),
      ),
    );
  }

  Widget _buildGradientOverlays() {
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Top Shadow
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 180,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.7), Colors.transparent],
                ),
              ),
            ),
          ),
          // Bottom Shadow
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 380,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                ),
              ),
            ),
          ),
          // Video recording border overlay
          if (_isRecording)
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFF43F5E), width: 4),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTopHud() {
    return Positioned(
      top: 50,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Close button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: _buildGlassIcon(Icons.close, size: 22),
          ),
          // Mode Indicator & Demo Toggle
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _isDemoMode ? const Color(0xFFF59E0B).withOpacity(0.2) : Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _isDemoMode ? const Color(0xFFF59E0B) : Colors.white24,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _isDemoMode ? const Color(0xFFF59E0B) : const Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isDemoMode ? 'DEMO MODE' : 'CAMERA ACTIVE',
                      style: TextStyle(
                        color: _isDemoMode ? const Color(0xFFF59E0B) : Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isDemoMode = !_isDemoMode;
                    if (!_isDemoMode) {
                      _initializeCamera();
                    }
                  });
                },
                child: _buildGlassIcon(
                  _isDemoMode ? Icons.videocam_outlined : Icons.videocam_off_outlined,
                  size: 18,
                  color: _isDemoMode ? const Color(0xFFF59E0B) : Colors.white,
                ),
              ),
            ],
          ),
          // Flash selector
          GestureDetector(
            onTap: _toggleFlash,
            child: _buildGlassIcon(
              _flashMode == 'OFF'
                  ? Icons.flash_off
                  : _flashMode == 'ON'
                      ? Icons.flash_on
                      : Icons.flash_auto,
              size: 22,
              color: _flashMode != 'OFF' ? const Color(0xFFF59E0B) : Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRightActionHud() {
    return Positioned(
      top: 150,
      right: 16,
      child: Column(
        children: [
          _buildSidebarButton(
            icon: Icons.music_note_rounded,
            label: 'Music',
            onTap: _showMusicSelectorSheet,
            color: _selectedSong != null ? const Color(0xFFF43F5E) : Colors.white,
          ),
          const SizedBox(height: 20),
          _buildSidebarButton(
            icon: Icons.auto_awesome_rounded,
            label: 'Beauty',
            onTap: () {
              setState(() {
                _beautyLevel = _beautyLevel >= 1.0 ? 0.0 : _beautyLevel + 0.2;
              });
            },
            badgeText: '${(_beautyLevel * 100).toInt()}%',
          ),
          const SizedBox(height: 20),
          _buildSidebarButton(
            icon: Icons.speed_rounded,
            label: 'Speed',
            onTap: () {
              setState(() {
                if (_speedMultiplier == 1.0) {
                  _speedMultiplier = 2.0;
                } else if (_speedMultiplier == 2.0) {
                  _speedMultiplier = 0.5;
                } else {
                  _speedMultiplier = 1.0;
                }
              });
            },
            badgeText: '${_speedMultiplier}x',
          ),
          const SizedBox(height: 20),
          // Zoom panel
          if (!_isDemoMode)
            Column(
              children: [
                _buildZoomPill(1.0),
                const SizedBox(height: 8),
                _buildZoomPill(2.0),
                const SizedBox(height: 8),
                _buildZoomPill(5.0),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildZoomPill(double scale) {
    final active = _zoomLevel == scale;
    return GestureDetector(
      onTap: () => _setZoom(scale),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF38BDF8) : Colors.black45,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white30, width: 1),
        ),
        child: Center(
          child: Text(
            '${scale.toInt()}x',
            style: TextStyle(
              color: active ? Colors.black : Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveMusicBadge() {
    if (_selectedSong == null) return const SizedBox.shrink();

    return Positioned(
      top: 100,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF43F5E).withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFF43F5E).withOpacity(0.5), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.music_note_rounded, color: Color(0xFFF43F5E), size: 16),
              const SizedBox(width: 8),
              Text(
                '${_selectedSong!['title']} - ${_selectedSong!['artist']}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              // Moving audio visualizer bars
              Row(
                children: List.generate(3, (i) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    width: 2,
                    height: _isSongPlaying ? (8.0 + (i * 4.0)) : 4,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF43F5E),
                      borderRadius: BorderRadius.all(Radius.circular(1)),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomControlsPanel(String currentTab) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // If live mode, show premium Stream Setup panel instead of filters
          if (currentTab == 'LIVE')
            _buildLiveSetupCard()
          else ...[
            // Filter slider row
            _buildFiltersSliderStrip(),
            const SizedBox(height: 20),
            // Central buttons row
            _buildCaptureButtonsRow(currentTab),
          ],
          const SizedBox(height: 24),
          // Tab bar at bottom
          _buildTabsScroller(),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildFiltersSliderStrip() {
    return SizedBox(
      height: 90,
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(_filters.length, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: _buildFilterThumbnail(
                  index: index,
                  title: _filterNames[index],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterThumbnail({required int index, required String title}) {
    final isActive = index == _selectedFilterIndex;
    final colors = _mockGradients[index % _mockGradients.length];

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      child: Opacity(
        opacity: isActive ? 1.0 : 0.5,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isActive ? 56 : 42,
              height: isActive ? 56 : 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: isActive ? Colors.white : Colors.white70,
                  width: isActive ? 3 : 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: isActive
                  ? const Center(
                      child: Icon(Icons.check, color: Colors.white, size: 20),
                    )
                  : null,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: isActive ? FontWeight.w900 : FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCaptureButtonsRow(String currentTab) {
    final isVideoTab = currentTab == 'REEL' || currentTab == 'VIDEO';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Gallery selector
          GestureDetector(
            onTap: _pickFromGallery,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 1.5),
              ),
              child: const Icon(Icons.photo_library_outlined, color: Colors.white, size: 22),
            ),
          ),

          // Central Capture Button
          GestureDetector(
            onTap: () {
              if (isVideoTab) {
                if (_isRecording) {
                  _stopVideoRecording();
                } else {
                  _startVideoRecording();
                }
              } else {
                _captureMedia();
              }
            },
            onLongPressStart: (_) {
              if (!isVideoTab) {
                _startVideoRecording();
              }
            },
            onLongPressEnd: (_) {
              if (!isVideoTab) {
                _stopVideoRecording();
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isRecording ? 98 : 88,
              height: _isRecording ? 98 : 88,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer ring
                  Container(
                    width: _isRecording ? 98 : 88,
                    height: _isRecording ? 98 : 88,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isVideoTab ? const Color(0xFFF43F5E) : Colors.white,
                        width: _isRecording ? 5 : 4,
                      ),
                    ),
                  ),
                  // Inner solid button
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: _isRecording ? 36 : 72,
                    height: _isRecording ? 36 : 72,
                    decoration: BoxDecoration(
                      shape: _isRecording ? BoxShape.rectangle : BoxShape.circle,
                      borderRadius: _isRecording ? BorderRadius.circular(8) : null,
                      gradient: isVideoTab
                          ? const LinearGradient(
                              colors: [Color(0xFFF43F5E), Color(0xFFE11D48)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : const LinearGradient(
                              colors: [Colors.white, Color(0xFFF1F5F9)],
                            ),
                    ),
                    child: _isRecording
                        ? null
                        : Center(
                            child: Icon(
                              isVideoTab ? Icons.videocam : Icons.camera_alt,
                              color: isVideoTab ? Colors.white : Colors.black87,
                              size: 26,
                            ),
                          ),
                  ),
                  // Recording progress indicator circular ring
                  if (_isRecording)
                    SizedBox(
                      width: 98,
                      height: 98,
                      child: CircularProgressIndicator(
                        value: _recordedSeconds / _maxDuration,
                        strokeWidth: 5,
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Camera flipping
          GestureDetector(
            onTap: _flipCamera,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 1.5),
              ),
              child: const Icon(Icons.cached, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveSetupCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withOpacity(0.8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'GO LIVE ROOM SETUP',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Title Field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextField(
                    controller: _liveTitleController,
                    style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                    decoration: const InputDecoration(
                      hintText: 'Enter live stream title...',
                      hintStyle: TextStyle(color: Colors.white30),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Category Chips Selector
                const Text(
                  'SELECT TOPIC CATEGORY',
                  style: TextStyle(color: Colors.white38, fontSize: 9, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Row(
                  children: ['Gaming', 'Music', 'Talk', 'Tech'].map((category) {
                    final isSel = _selectedLiveCategory == category;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedLiveCategory = category;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: isSel ? const Color(0xFFF43F5E) : Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSel ? Colors.transparent : Colors.white12,
                          ),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSel ? Colors.white : Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                // Pulse Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: _triggerGoLive,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.sensors_rounded, color: Colors.white),
                          SizedBox(width: 8),
                          Text(
                            'GO LIVE NOW',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabsScroller() {
    return SizedBox(
      height: 38,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_tabs.length, (index) {
              final isSel = index == _selectedTabIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedTabIndex = index;
                    _recordedSeconds = 0;
                    _isRecording = false;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _tabs[index],
                        style: TextStyle(
                          color: isSel ? Colors.white : Colors.white38,
                          fontSize: 12,
                          fontWeight: isSel ? FontWeight.w900 : FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      if (isSel) ...[
                        const SizedBox(height: 6),
                        Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: Color(0xFFF43F5E),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildGoLiveCountdownOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.9),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _pulseController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 0.8 + (_pulseController.value * 0.4),
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red.withOpacity(0.1),
                      border: Border.all(color: Colors.red.withOpacity(0.4), width: 3),
                    ),
                    child: Center(
                      child: Text(
                        '$_liveCountdown',
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 80,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            const Text(
              'Broadcasting Live in...',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _liveTitleController.text,
              style: const TextStyle(color: Colors.white30, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassIcon(IconData icon, {double size = 20, Color color = Colors.white}) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white12),
      ),
      child: Center(
        child: Icon(icon, size: size, color: color),
      ),
    );
  }

  Widget _buildSidebarButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    String? badgeText,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, color: color, size: 20),
                if (badgeText != null)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badgeText,
                        style: const TextStyle(color: Colors.black, fontSize: 8, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white60, fontSize: 9, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
