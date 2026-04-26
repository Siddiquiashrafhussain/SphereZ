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
        () => Container(
          height: 68,
          decoration: BoxDecoration(
            color: darkMode ? SColors.black : Colors.white,
            border: Border(
              top: BorderSide(color: darkMode ? SColors.grey : const Color(0xFFE2E8F0), width: 1),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                offset: const Offset(0, -4),
                blurRadius: 12,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildCustomNavItem(
                icon: Icons.home_rounded,
                label: "Home",
                isSelected: controller.selectedIndex.value == 0,
                darkMode: darkMode,
                onTap: () => controller.updateIndex(0),
              ),
              _buildCustomNavItem(
                icon: Icons.play_circle_outline_rounded,
                label: "Reels",
                isSelected: controller.selectedIndex.value == 1,
                darkMode: darkMode,
                onTap: () => controller.updateIndex(1),
              ),
              GestureDetector(
                onTap: () => controller.updateIndex(2),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: controller.selectedIndex.value == 2
                        ? (darkMode ? Colors.white : const Color(0xFF0F172A))
                        : const Color(0xFF475569),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        offset: const Offset(0, 4),
                        blurRadius: 8,
                      )
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add_rounded, 
                      color: controller.selectedIndex.value == 2 && darkMode
                          ? Colors.black
                          : Colors.white, 
                      size: 22,
                    ),
                  ),
                ),
              ),
              _buildCustomNavItem(
                icon: Icons.grid_on_rounded,
                label: "Posts",
                isSelected: controller.selectedIndex.value == 3,
                darkMode: darkMode,
                onTap: () => controller.updateIndex(3),
              ),
              _buildCustomNavItem(
                icon: Icons.account_circle_rounded,
                label: "Profile",
                isSelected: controller.selectedIndex.value == 4,
                darkMode: darkMode,
                onTap: () => controller.updateIndex(4),
              ),
            ],
          ),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }

  Widget _buildCustomNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required bool darkMode,
    required VoidCallback onTap,
  }) {
    final color = isSelected
        ? (darkMode ? Colors.white : const Color(0xFF0F172A))
        : (darkMode ? SColors.grey : const Color(0xFF64748B));
    
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: color,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: color,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const ReelsScreen(),
    const CreateScreen(),
    const PostsScreen(),
    ProfileScreen(),
  ];

  void updateIndex(int index) {
    selectedIndex.value = index;
  }
}
