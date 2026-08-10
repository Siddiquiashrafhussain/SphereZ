import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../../util/helpers/helper_functions.dart';
import 'package:sphere/data/repositories_authentication/authentication_repository.dart';

class SettingsAndActivityScreen extends StatelessWidget {
  const SettingsAndActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    final bgColor = isDark ? Colors.black : const Color(0xFFF5F7F8);
    final headerBgColor = isDark ? Colors.black.withOpacity(0.8) : Colors.white.withOpacity(0.8);
    final textColor = isDark ? Colors.white : const Color(0xFF0F172A);
    final searchBgColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
    final sectionHeaderColor = isDark ? Colors.white60 : const Color(0xFF0F172A).withOpacity(0.60);
    final itemDividerColor = isDark ? Colors.white10 : const Color(0xFFF8FAFC);
    final iconColor = isDark ? Colors.white70 : const Color(0xFF334155);
    final arrowColor = isDark ? Colors.white30 : const Color(0xFF94A3B8);
    final cardBgColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC);
    final cardBorderColor = isDark ? Colors.white12 : const Color(0xFFF1F5F9);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header with Search Bar
            Container(
              decoration: BoxDecoration(
                color: headerBgColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(0, 4),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 8.0, right: 16.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: textColor),
                          onPressed: () => Get.back(),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Settings and activity',
                            style: TextStyle(
                              color: textColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: searchBgColor,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 16,
                            fontFamily: 'Inter',
                          ),
                          prefixIcon: const Icon(Icons.search, color: Color(0xFF64748B), size: 20),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
                        ),
                        style: TextStyle(color: textColor, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 40.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Your Account Section
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0, bottom: 8.0, left: 16.0, right: 16.0),
                        child: Text(
                          'Your account'.toUpperCase(),
                          style: TextStyle(
                            color: sectionHeaderColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Inter',
                            letterSpacing: 0.70,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(24),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: cardBgColor,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: cardBorderColor),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0F6DF0).withOpacity(0.10),
                                    shape: BoxShape.circle,
                                    image: const DecorationImage(
                                      image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            'Ashraf Hussain siddiqui',
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              fontFamily: 'Inter',
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          const Icon(Icons.verified, color: Color(0xFF0F6DF0), size: 16),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '@Ashraf_sab_officel',
                                        style: TextStyle(
                                          color: isDark ? Colors.white70 : const Color(0xFF64748B),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_ios, size: 12, color: arrowColor),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // How You Use Spherez Section
                      _buildSection(
                        title: 'How you use Spherez',
                        items: [
                          _SettingsItemData(icon: Icons.bookmark_border, title: 'Saved'),
                          _SettingsItemData(icon: Icons.file_download_outlined, title: 'Downloads'),
                          _SettingsItemData(icon: Icons.history, title: 'History'),
                          _SettingsItemData(icon: Icons.notifications_none, title: 'Notifications'),
                          _SettingsItemData(icon: Icons.access_time, title: 'Time management'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // For Professionals Section
                      _buildSection(
                        title: 'For professionals',
                        items: [
                          _SettingsItemData(icon: Icons.work_outline, title: 'Spherez Studio'),
                          _SettingsItemData(icon: Icons.insert_chart_outlined, title: 'Insights'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // Who Can See Your Content Section
                      _buildSection(
                        title: 'Who can see your content',
                        items: [
                          _SettingsItemData(icon: Icons.lock_outline, title: 'Account privacy'),
                          _SettingsItemData(icon: Icons.stars, title: 'Close Friends'),
                          _SettingsItemData(icon: Icons.block, title: 'Blocked'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // How Others Can Interact With You Section
                      _buildSection(
                        title: 'How other can interact with you',
                        items: [
                          _SettingsItemData(icon: Icons.chat_bubble_outline, title: 'Messages and story replies'),
                          _SettingsItemData(icon: Icons.videocam_outlined, title: 'Video chat'),
                          _SettingsItemData(icon: Icons.mode_comment_outlined, title: 'Comments'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // Your App and Media Section
                      _buildSection(
                        title: 'Your app and media',
                        items: [
                          _SettingsItemData(icon: Icons.phonelink_setup, title: 'Device permissions'),
                          _SettingsItemData(icon: Icons.language, title: 'Language'),
                          _SettingsItemData(icon: Icons.public, title: 'Website Permissions'),
                          _SettingsItemData(icon: Icons.data_usage, title: 'Data usage and media quality'),
                          _SettingsItemData(icon: Icons.accessibility, title: 'Accessibility and translations'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // More Info and Support Section
                      _buildSection(
                        title: 'More info and support',
                        items: [
                          _SettingsItemData(icon: Icons.help_outline, title: 'Help'),
                          _SettingsItemData(icon: Icons.account_circle_outlined, title: 'Account Status'),
                          _SettingsItemData(icon: Icons.privacy_tip_outlined, title: 'Privacy Center'),
                          _SettingsItemData(icon: Icons.info_outline, title: 'About'),
                        ],
                        textColor: textColor,
                        sectionHeaderColor: sectionHeaderColor,
                        itemDividerColor: itemDividerColor,
                        iconColor: iconColor,
                        arrowColor: arrowColor,
                      ),

                      // Login Section
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 16.0, bottom: 8.0, left: 16.0, right: 16.0),
                              child: Text(
                                'Login'.toUpperCase(),
                                style: TextStyle(
                                  color: sectionHeaderColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Inter',
                                  letterSpacing: 0.70,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {},
                              child: Container(
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(color: itemDividerColor)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.person_add_alt, color: Color(0xFF16A34A), size: 22),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Add Account',
                                        style: TextStyle(
                                          color: isDark ? Colors.green[400] : const Color(0xFF16A34A),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => AuthenticationRepository.instance.logout(),
                              child: Container(
                                padding: const EdgeInsets.all(16.0),
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(color: itemDividerColor)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.logout, color: Color(0xFFEF4444), size: 22),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        'Log out',
                                        style: TextStyle(
                                          color: isDark ? Colors.red[400] : const Color(0xFFEF4444),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Inter',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<_SettingsItemData> items,
    required Color textColor,
    required Color sectionHeaderColor,
    required Color itemDividerColor,
    required Color iconColor,
    required Color arrowColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16.0, bottom: 8.0, left: 16.0, right: 16.0),
            child: Text(
              title.toUpperCase(),
              style: TextStyle(
                color: sectionHeaderColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                fontFamily: 'Inter',
                letterSpacing: 0.70,
              ),
            ),
          ),
          Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return InkWell(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                  decoration: BoxDecoration(
                    border: index > 0 ? Border(top: BorderSide(color: itemDividerColor)) : null,
                  ),
                  child: Row(
                    children: [
                      Icon(item.icon, color: iconColor, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios, size: 12, color: arrowColor),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SettingsItemData {
  final IconData icon;
  final String title;

  _SettingsItemData({required this.icon, required this.title});
}


