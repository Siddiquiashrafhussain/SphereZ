import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/constants/image_strings.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'features/app_store/views/create/create_screen.dart';
import 'features/app_store/views/home/home_screen.dart';
import 'features/app_store/views/posts/posts_screen.dart';
import 'features/app_store/views/profile/profile_screen.dart';
import 'features/app_store/views/reel/reel_screen.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = THelperFunctions.isDarkMode(context);

    return Scaffold(
      bottomNavigationBar: Obx(
            () => BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          selectedItemColor: darkMode ? SColors.white : SColors.primary,
          unselectedItemColor: darkMode ? SColors.grey : SColors.black,
          backgroundColor: darkMode ? SColors.black : Colors.white,
          elevation: 5,
          currentIndex: controller.selectedIndex.value,
          onTap: (index) => controller.updateIndex(index),
          items: [
            _buildNavBarItem(
              TImages.home1,
              "Home",
              controller.selectedIndex.value == 0,
              darkMode,
            ),
            _buildNavBarItem(
              TImages.reels,
              "Reels",
              controller.selectedIndex.value == 1,
              darkMode,
            ),
            _buildNavBarItem(
              TImages.create,
              "Create",
              controller.selectedIndex.value == 2,
              darkMode,
            ),
            _buildNavBarItem(
              TImages.following,
              "Posts",
              controller.selectedIndex.value == 3,
              darkMode,
            ),
            _buildNavBarItem(
              TImages.profile,
              "Profile",
              controller.selectedIndex.value == 4,
              darkMode,
            ),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }

  BottomNavigationBarItem _buildNavBarItem(
      String imagePath,
      String label,
      bool isSelected,
      bool darkMode,
      ) {
    return BottomNavigationBarItem(
      icon: ImageIcon(
        AssetImage(imagePath),
        size: 24,
        color: isSelected
            ? (darkMode ? SColors.white : SColors.primary)
            : (darkMode ? SColors.grey : SColors.black),
      ),
      label: label,
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  // List of screens to navigate between
  final screens = [
    const HomeScreen(),
    const ReelsScreen(),
    const CreateScreen(),
    const PostsScreen(),
    ProfileScreen(),
  ];

  // Method to update selected index
  void updateIndex(int index) {
    selectedIndex.value = index;
  }
}
