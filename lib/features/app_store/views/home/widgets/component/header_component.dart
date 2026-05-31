import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:sphere/features/app_store/views/search/search_screen.dart';
import 'package:sphere/features/app_store/views/notifications/notification_screen.dart';
import 'package:sphere/features/app_store/views/chat/chat_list_screen.dart';
import 'package:sphere/util/constants/image_strings.dart';

class HeaderComponent extends StatelessWidget implements PreferredSizeWidget {
  final bool showMenuIcon;
  final VoidCallback? onMenuTap;

  const HeaderComponent({super.key, this.showMenuIcon = false, this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final borderColor = isDark ? Colors.white24 : const Color(0xFFE2E8F0);

    return Container(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(bottom: BorderSide(color: borderColor, width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: SizedBox(
                width: 130, // expanded slightly for better font fitting
                height: 37,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: Image.asset(
                        isDark ? TImages.darkAppLogo : TImages.lightAppLogo,
                        width: 42,
                        height: 37,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 42,
                            height: 37,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: textColor,
                            ),
                            child: Center(
                              child: Text(
                                'S',
                                style: TextStyle(
                                  color: bgColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      left: 46, // slight offset to give breathing room from logo
                      top: 0,
                      child: SizedBox(
                        height: 37,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            'Shere',
                            style: GoogleFonts.luxuriousScript(
                              color: textColor,
                              fontSize: 32,
                              fontWeight: FontWeight.w400,
                              height: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(onTap: () => Get.to(() => const SearchScreen()), child: Icon(CupertinoIcons.search, color: textColor, size: 26)),
                const SizedBox(width: 14),
                InkWell(onTap: () => Get.to(() => const NotificationScreen()), child: Icon(CupertinoIcons.bell, color: textColor, size: 26)),
                const SizedBox(width: 14),
                InkWell(
                  onTap: () => Get.to(() => const ChatListScreen()),
                  child: Icon(
                    CupertinoIcons.chat_bubble_text,
                    color: textColor,
                    size: 26,
                  ),
                ),
                if (showMenuIcon) ...[
                  const SizedBox(width: 14),
                  InkWell(
                    onTap: onMenuTap,
                    child: Icon(
                      Icons.menu,
                      color: textColor,
                      size: 28,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    // 37 height + 16 (8 top + 8 bottom padding)
    return const Size.fromHeight(53.0);
  }
}
