import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/controllers/post_controller.dart';
import 'package:sphere/navigation_menu.dart';
import 'post_gallery_view.dart';
import 'post_filter_view.dart';
import 'post_details_view.dart';

class PostFlowContainer extends StatefulWidget {
  final VoidCallback onCancel;
  final Widget tabsScroller;

  const PostFlowContainer({super.key, required this.onCancel, required this.tabsScroller});

  @override
  _PostFlowContainerState createState() => _PostFlowContainerState();
}

class _PostFlowContainerState extends State<PostFlowContainer> {
  int _currentStep = 0;
  List<AssetEntity> _selectedMedia = [];

  void _nextStepFromGallery(List<AssetEntity> selected) {
    setState(() {
      _selectedMedia = selected;
      _currentStep = 1;
    });
  }

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() {
        _currentStep++;
      });
    } else {
      // Final submission logic could go here
      widget.onCancel();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    } else {
      widget.onCancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: _buildCurrentStep(),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return PostGalleryView(
          key: const ValueKey(0),
          tabsScroller: widget.tabsScroller,
          onNext: _nextStepFromGallery,
        );
      case 1:
        return PostFilterView(
          key: const ValueKey(1),
          selectedMedia: _selectedMedia,
          onNext: _nextStep,
          onBack: _previousStep,
        );
      case 2:
        return PostDetailsView(
          key: const ValueKey(2),
          selectedMedia: _selectedMedia,
          onNext: _nextStepFromGallery, // Not really used here, but satisfying signature
          onPost: (caption) async {
             String? mediaPath;
             if (_selectedMedia.isNotEmpty) {
               final file = await _selectedMedia.first.file;
               mediaPath = file?.path;
             }
             Get.put(PostController()).addPost(caption, mediaPath, isInstagramStyle: true);
             
             // Reset create state
             setState(() {
               _currentStep = 0;
               _selectedMedia = [];
             });
             
             // Navigate to Home tab
             Get.put(NavigationController()).updateIndex(0);
          },
          onBack: _previousStep,
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
