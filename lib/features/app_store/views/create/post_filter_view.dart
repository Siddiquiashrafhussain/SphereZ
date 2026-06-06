import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class PostFilterView extends StatelessWidget {
  final List<AssetEntity> selectedMedia;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const PostFilterView({
    super.key, 
    required this.selectedMedia, 
    required this.onNext, 
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121212),
      child: SafeArea(
        child: Column(
          children: [
            // Top Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: onBack,
                  child: const Icon(Icons.close, color: Colors.white, size: 28),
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
                  onTap: onNext,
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
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  // Main Image
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: 342,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE1EAEB),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x0A2A3435),
                            blurRadius: 40,
                            offset: Offset(0, 0),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: selectedMedia.isNotEmpty
                          ? AssetEntityImage(
                              selectedMedia.first, // Preview the first one
                              isOriginal: true,
                              fit: BoxFit.cover,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Tabs
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    color: const Color(0xFF121212),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Filter',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 32),
                        const Column(
                          children: [
                            Text(
                              'Edit',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4),
                            SizedBox(height: 4, width: 4), // Placeholder for unselected
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Filter List
                  SizedBox(
                    height: 132,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      children: [
                        _buildFilterItem('Normal', isSelected: true),
                        const SizedBox(width: 12),
                        _buildFilterItem('Clarendon'),
                        const SizedBox(width: 12),
                        _buildFilterItem('Gingham'),
                        const SizedBox(width: 12),
                        _buildFilterItem('Moon'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }

  Widget _buildFilterItem(String name, {bool isSelected = false}) {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: const Color(0xFF262626),
            borderRadius: BorderRadius.circular(24),
            border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
          ),
          clipBehavior: Clip.antiAlias,
          child: selectedMedia.isNotEmpty
              ? AssetEntityImage(
                  selectedMedia.first,
                  isOriginal: false,
                  thumbnailSize: const ThumbnailSize.square(200),
                  fit: BoxFit.cover,
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
