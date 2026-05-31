import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'media_preview_screen.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  _CreateScreenState createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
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

  int _selectedFilterIndex = 0; // 0 is NORMAL/VINTAGE
  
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


  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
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
          _selectedCameraIndex = 0; // Default to the first camera (usually back)
          await _setupCameraController();
        } else {
          setState(() {
            _hasCameraError = true;
            _cameraErrorMessage = 'No cameras found on this device.\n(If using an emulator, enable simulated cameras in AVD settings)';
          });
        }
      } else {
        setState(() {
          _hasCameraError = true;
          _cameraErrorMessage = 'Camera permission is required to use this feature.';
        });
      }
    } catch (e) {
      setState(() {
        _hasCameraError = true;
        _cameraErrorMessage = 'Error initializing camera: $e';
      });
      debugPrint("Error initializing camera: $e");
    }
  }

  Future<void> _setupCameraController() async {
    if (_cameras == null || _cameras!.isEmpty) return;

    final camera = _cameras![_selectedCameraIndex];
    _cameraController = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: true,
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
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _flipCamera() async {
    if (_cameras == null || _cameras!.length < 2) return;

    setState(() {
      _isCameraInitialized = false;
    });

    _selectedCameraIndex = (_selectedCameraIndex + 1) % _cameras!.length;
    await _setupCameraController();
  }

  Future<void> _captureMedia() async {
    if (!_isCameraInitialized || _cameraController == null) return;
    
    // LIVE mode doesn't capture normally
    if (_tabs[_selectedTabIndex] == 'LIVE') return;

    try {
      final XFile file = await _cameraController!.takePicture();
      _navigateToPreview(file, false);
    } catch (e) {
      debugPrint("Error taking picture: $e");
    }
  }

  Future<void> _startVideoRecording() async {
    if (!_isCameraInitialized || _cameraController == null) return;
    if (_cameraController!.value.isRecordingVideo) return;

    try {
      await _cameraController!.startVideoRecording();
      setState(() {
        _isRecording = true;
      });
    } catch (e) {
      debugPrint("Error starting video recording: $e");
    }
  }

  Future<void> _stopVideoRecording() async {
    if (!_isCameraInitialized || _cameraController == null) return;
    if (!_cameraController!.value.isRecordingVideo) return;

    try {
      final XFile file = await _cameraController!.stopVideoRecording();
      setState(() {
        _isRecording = false;
      });
      _navigateToPreview(file, true);
    } catch (e) {
      debugPrint("Error stopping video recording: $e");
    }
  }

  Future<void> _pickFromGallery() async {
    final ImagePicker picker = ImagePicker();
    // Allow picking both images and video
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
        builder: (context) => MediaPreviewScreen(file: file, isVideo: isVideo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Camera View
          GestureDetector(
            onHorizontalDragEnd: (details) {
              if (details.primaryVelocity == null) return;
              if (details.primaryVelocity! < 0) {
                // Swiped Left
                if (_selectedFilterIndex < _filters.length - 1) {
                  setState(() => _selectedFilterIndex++);
                } else {
                  setState(() => _selectedFilterIndex = 0);
                }
              } else if (details.primaryVelocity! > 0) {
                // Swiped Right
                if (_selectedFilterIndex > 0) {
                  setState(() => _selectedFilterIndex--);
                } else {
                  setState(() => _selectedFilterIndex = _filters.length - 1);
                }
              }
            },
            child: Container(
              color: const Color(0xFF1E1E1E), // Fallback dark gray
              child: _hasCameraError
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.videocam_off, color: Colors.white54, size: 64),
                            const SizedBox(height: 16),
                            Text(
                              _cameraErrorMessage,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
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
          ),

          // Top Gradient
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
                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Bottom Gradient
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 280,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Top Row Actions
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    _buildModernIcon(Icons.flash_off, size: 26),
                    const SizedBox(width: 16),
                    _buildModernIcon(Icons.settings_outlined, size: 26),
                  ],
                ),
              ],
            ),
          ),

          // Right Side Actions
          Positioned(
            top: 250,
            right: 16,
            child: Column(
              children: [
                _buildModernIcon(Icons.music_note),
                const SizedBox(height: 24),
                _buildModernIcon(Icons.text_fields),
                const SizedBox(height: 24),
                _buildModernIcon(Icons.auto_awesome),
                const SizedBox(height: 24),
                _buildModernIcon(Icons.grid_view),
                const SizedBox(height: 24),
                _buildModernIcon(Icons.keyboard_arrow_down),
              ],
            ),
          ),

          // Bottom Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Filters Row
                SizedBox(
                  height: 96,
                  child: Center(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: List.generate(_filters.length, (index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: _buildFilterItem(
                              index: index,
                              title: _filterNames[index],
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Record Actions Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Gallery Picker
                      GestureDetector(
                        onTap: _pickFromGallery,
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                          ),
                          child: ClipOval(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                              child: const Icon(Icons.photo, color: Colors.white),
                            ),
                          ),
                        ),
                      ),

                      // Record Button
                      GestureDetector(
                        onTap: () {
                          final currentTab = _tabs[_selectedTabIndex];
                          if (currentTab == 'POST' || currentTab == 'STORY') {
                            _captureMedia();
                          } else if (currentTab == 'REEL' || currentTab == 'VIDEO') {
                            if (_isRecording) {
                              _stopVideoRecording();
                            } else {
                              _startVideoRecording();
                            }
                          } else if (currentTab == 'LIVE') {
                            // Go Live functionality (placeholder)
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Starting Live Stream...')),
                            );
                          }
                        },
                        onLongPressStart: (_) {
                          final currentTab = _tabs[_selectedTabIndex];
                          if (currentTab == 'STORY' || currentTab == 'POST') {
                            _startVideoRecording();
                          }
                        },
                        onLongPressEnd: (_) {
                          final currentTab = _tabs[_selectedTabIndex];
                          if (currentTab == 'STORY' || currentTab == 'POST') {
                            _stopVideoRecording();
                          }
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: _isRecording ? 104 : 96,
                          height: _isRecording ? 104 : 96,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Outer Ring
                              Container(
                                width: _isRecording ? 104 : 96,
                                height: _isRecording ? 104 : 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: _tabs[_selectedTabIndex] == 'LIVE' 
                                      ? Colors.red.withOpacity(0.5) 
                                      : Colors.white.withOpacity(0.3), 
                                    width: _isRecording ? 4 : 3
                                  ),
                                ),
                              ),
                              // Inner Button
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: _isRecording ? 48 : 80,
                                height: _isRecording ? 48 : 80,
                                decoration: BoxDecoration(
                                  shape: _isRecording ? BoxShape.rectangle : BoxShape.circle,
                                  borderRadius: _isRecording ? BorderRadius.circular(8) : null,
                                  color: _tabs[_selectedTabIndex] == 'LIVE' 
                                      ? Colors.red 
                                      : null,
                                  gradient: _tabs[_selectedTabIndex] == 'LIVE' 
                                      ? null 
                                      : const LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [Color(0xFFF43F5E), Color(0xFFFB923C)],
                                        ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: _tabs[_selectedTabIndex] == 'LIVE' 
                                        ? Colors.red.withOpacity(0.4) 
                                        : const Color(0xFFF43F5E).withOpacity(0.4),
                                      blurRadius: _isRecording ? 30 : 20,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                  border: Border.all(color: Colors.white, width: _isRecording ? 0 : 4),
                                ),
                                child: _tabs[_selectedTabIndex] == 'LIVE' && !_isRecording
                                    ? const Center(
                                        child: Text(
                                          'LIVE',
                                          style: TextStyle(
                                            color: Colors.white, 
                                            fontWeight: FontWeight.bold, 
                                            fontSize: 12
                                          ),
                                        )
                                      )
                                    : null,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Camera Flip Button
                      GestureDetector(
                        onTap: _flipCamera,
                        child: ClipOval(
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                            child: Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
                              ),
                              child: const Icon(Icons.flip_camera_ios_outlined, color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Bottom Tabs
                SizedBox(
                  height: 40,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_tabs.length, (index) {
                          final isActive = index == _selectedTabIndex;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedTabIndex = index;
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
                                      color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
                                      fontSize: 12,
                                      fontFamily: 'Inter',
                                      fontWeight: isActive ? FontWeight.w800 : FontWeight.w700,
                                      letterSpacing: 2.4,
                                    ),
                                  ),
                                  if (isActive) ...[
                                    const SizedBox(height: 6),
                                    Container(
                                      width: 4,
                                      height: 4,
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
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernIcon(IconData icon, {double size = 30}) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Icon(
        icon,
        color: Colors.white,
        size: size,
        shadows: const [
          Shadow(
            color: Colors.black45,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterItem({
    required int index,
    required String title,
    LinearGradient? gradient,
    Color? color,
  }) {
    final isActive = index == _selectedFilterIndex;
    
    // Auto-generate some gradients based on index to look cool if not provided
    final List<Color> fallbackColors = [
      Colors.grey,
      Colors.blue,
      Colors.orange,
      Colors.purple,
      Colors.green,
      Colors.cyan,
      Colors.pink,
    ];
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      child: Opacity(
        opacity: isActive ? 1.0 : 0.6,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: isActive ? 60 : 44,
              height: isActive ? 60 : 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: gradient ?? LinearGradient(colors: [fallbackColors[index % fallbackColors.length].withOpacity(0.5), fallbackColors[index % fallbackColors.length]]),
                color: color,
                border: Border.all(
                  color: isActive ? Colors.white : Colors.white.withOpacity(0.6),
                  width: isActive ? 3 : 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontFamily: 'Inter',
                fontWeight: isActive ? FontWeight.w900 : FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
