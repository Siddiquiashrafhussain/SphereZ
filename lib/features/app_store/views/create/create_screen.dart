import 'dart:ui';
import 'package:flutter/material.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  _CreateScreenState createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  int _selectedTabIndex = 2; // Default to STORY
  final List<String> _tabs = ['POST', 'REEL', 'STORY', 'VIDEO', 'LIVE'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Camera View (using a dark color fallback)
          Container(
            color: const Color(0xFF1E1E1E), // Fallback dark gray
            // You can replace this with CameraPreview or Image.asset later
          ),

          // Top Gradient
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 150,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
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
            height: 350,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.6),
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
                    _buildTopIcon(Icons.flash_off),
                    const SizedBox(width: 12),
                    _buildTopIcon(Icons.settings_outlined),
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
                _buildSideIcon(Icons.music_note),
                const SizedBox(height: 16),
                _buildSideIcon(Icons.text_fields),
                const SizedBox(height: 16),
                _buildSideIcon(Icons.auto_awesome),
                const SizedBox(height: 16),
                _buildSideIcon(Icons.grid_view),
                const SizedBox(height: 16),
                _buildSideIcon(Icons.keyboard_arrow_down),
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
                        children: [
                          _buildFilterItem(
                            title: 'VINTAGE',
                            gradient: const LinearGradient(colors: [Color(0xFFFDE68A), Color(0xFFFB923C)]),
                            isActive: false,
                          ),
                          const SizedBox(width: 20),
                          _buildFilterItem(
                            title: 'B&W',
                            color: const Color(0xFF52525B),
                            isActive: false,
                          ),
                          const SizedBox(width: 20),
                          _buildFilterItem(
                            title: 'GLOW',
                            gradient: const LinearGradient(colors: [Color(0xFF60A5FA), Color(0xFF34D399)]),
                            isActive: true,
                          ),
                          const SizedBox(width: 20),
                          _buildFilterItem(
                            title: 'CYBER',
                            gradient: const LinearGradient(colors: [Color(0xFF9333EA), Color(0xFFEC4899)]),
                            isActive: false,
                          ),
                          const SizedBox(width: 20),
                          _buildFilterItem(
                            title: 'PORTRAIT',
                            color: const Color(0xFFFECDD3),
                            isActive: false,
                          ),
                        ],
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
                      Container(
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

                      // Record Button
                      SizedBox(
                        width: 96,
                        height: 96,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer Ring
                            Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
                              ),
                            ),
                            // Inner Button
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [Color(0xFFF43F5E), Color(0xFFFB923C)],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFF43F5E).withOpacity(0.4),
                                    blurRadius: 20,
                                    spreadRadius: 0,
                                  ),
                                ],
                                border: Border.all(color: Colors.white, width: 4),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Camera Flip Button
                      ClipOval(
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

  Widget _buildTopIcon(IconData icon) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildSideIcon(IconData icon) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }

  Widget _buildFilterItem({
    required String title,
    LinearGradient? gradient,
    Color? color,
    required bool isActive,
  }) {
    return Opacity(
      opacity: isActive ? 1.0 : 0.6,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: isActive ? 61.6 : 48,
            height: isActive ? 61.6 : 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: gradient,
              color: color,
              border: Border.all(
                color: isActive ? Colors.white : Colors.white.withOpacity(0.4),
                width: isActive ? 3 : 2,
              ),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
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
    );
  }
}
