import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sphere/util/constants/colors.dart';
import 'package:sphere/util/helpers/helper_functions.dart';
import 'package:sphere/util/constants/image_strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.backgroundColor,
    this.showBackArrow = false,
    this.leadingOnPressed,
    this.actions,
    this.bottom,
  });

  final Color? backgroundColor;
  final bool showBackArrow;
  final VoidCallback? leadingOnPressed;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = THelperFunctions.isDarkMode(context);

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor:
          backgroundColor ?? (isDarkMode ? SColors.black : SColors.white),
      elevation: 0,
      titleSpacing: 16,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: isDarkMode ? SColors.grey : const Color(0xFFE2E8F0),
          height: 1.0,
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.asset(
              isDarkMode ? TImages.darkAppLogo : TImages.lightAppLogo,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: isDarkMode ? Colors.white : const Color(0xFF0F172A),
                child: Center(
                  child: Text(
                    'S',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: isDarkMode ? const Color(0xFF0F172A) : Colors.white,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'Shere',
            style: GoogleFonts.luxuriousScript(
              fontSize: 28,
              fontWeight: FontWeight.w400,
              color: isDarkMode ? SColors.white : const Color(0xFF0F172A),
              height: 1.0,
            ),
          ),
        ],
      ),
      actions: actions ??
          [
            _buildIcon(
              'assets/icons/search-interface-symbol.png',
              isDarkMode,
              () {},
              fallbackIcon: Icons.search_rounded,
            ),
            const SizedBox(width: 10),
            _buildIcon(
              'assets/icons/bell (1).png',
              isDarkMode,
              () {},
              fallbackIcon: Icons.notifications_none_rounded,
            ),
            const SizedBox(width: 10),
            _buildIcon(
              'assets/icons/chat.png',
              isDarkMode,
              () {},
              fallbackIcon: Icons.chat_bubble_outline_rounded,
            ),
            const SizedBox(width: 16),
          ],
    );
  }

  Widget _buildIcon(String assetPath, bool isDarkMode, VoidCallback onPressed, {IconData? fallbackIcon}) {
    return GestureDetector(
      onTap: onPressed,
      child: fallbackIcon != null
          ? Icon(fallbackIcon, color: isDarkMode ? SColors.white : const Color(0xFF0F172A), size: 26)
          : Image.asset(
              assetPath,
              height: 26,
              width: 26,
              color: isDarkMode ? SColors.white : const Color(0xFF0F172A),
            ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
