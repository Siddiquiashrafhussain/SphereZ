import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sphere/features/app_store/views/videos/widgets/up_next_video_card.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class VideoDetailsScreen extends StatefulWidget {
  const VideoDetailsScreen({super.key});

  @override
  State<VideoDetailsScreen> createState() => _VideoDetailsScreenState();
}

class _VideoDetailsScreenState extends State<VideoDetailsScreen> {
  bool isAutoplayEnabled = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
    final surfaceColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3435);
    final Color secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF596061);
    final pillBgColor = isDark ? const Color(0xFF1E293B) : const Color(0xFFF2F4F4);

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          // Combined Header and Video Player (Pinned)
          SliverPersistentHeader(
            pinned: true,
            delegate: _VideoDetailsHeaderDelegate(
              topPadding: MediaQuery.of(context).padding.top,
              surfaceColor: surfaceColor,
              textColor: textColor,
              onBack: () => Navigator.pop(context),
              video: Container(
                height: 220,
                width: double.infinity,
                color: Colors.black,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Opacity(
                      opacity: 0.60,
                      child: Image.network(
                        'https://picsum.photos/seed/video1/600/337',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      color: Colors.black.withOpacity(0.30),
                    ),
                    // Progress Bar
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 4,
                        color: Colors.white.withOpacity(0.20),
                        alignment: Alignment.centerLeft,
                        child: Container(
                          width: 130,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5E5E5E),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.white.withOpacity(0.50),
                                blurRadius: 8,
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Play Button
                    Center(
                      child: Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.20),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withOpacity(0.30)),
                        ),
                        child: const Center(
                          child: Icon(Icons.play_arrow, color: Colors.white, size: 32),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Main Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Stats
                  Text(
                    'How to Build a Modern Website with Next.js and Tailwind CSS',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.375, // 27.50 / 20
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '1.2M VIEWS',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 11,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.55,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '•',
                          style: TextStyle(
                            color: secondaryTextColor.withOpacity(0.50),
                            fontSize: 11,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.55,
                          ),
                        ),
                      ),
                      Text(
                        '2 WEEKS AGO',
                        style: TextStyle(
                          color: secondaryTextColor,
                          fontSize: 11,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.55,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Action Row (Scrollable)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    child: Row(
                      children: [
                        // Like/Dislike Pill
                        Container(
                          height: 32,
                          decoration: BoxDecoration(
                            color: pillBgColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: () {},
                                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Row(
                                    children: [
                                      Icon(CupertinoIcons.hand_thumbsup, size: 16, color: textColor),
                                      const SizedBox(width: 8),
                                      Text(
                                        '124K',
                                        style: TextStyle(
                                          color: textColor,
                                          fontSize: 12,
                                          fontFamily: 'Inter',
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Container(width: 1, height: 16, color: isDark ? Colors.grey[700] : Colors.grey[300]),
                              InkWell(
                                onTap: () {},
                                borderRadius: const BorderRadius.horizontal(right: Radius.circular(16)),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Icon(CupertinoIcons.hand_thumbsdown, size: 16, color: textColor),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Share Pill
                        _buildActionPill(CupertinoIcons.arrow_turn_up_right, 'Share', pillBgColor, textColor),
                        const SizedBox(width: 8),
                        // Save Pill
                        _buildActionPill(CupertinoIcons.bookmark, 'Save', pillBgColor, textColor),
                        const SizedBox(width: 8),
                        // More Pill
                        Container(
                          height: 32,
                          width: 32,
                          decoration: BoxDecoration(
                            color: pillBgColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.more_horiz, size: 16, color: textColor),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Creator Row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      color: pillBgColor.withOpacity(isDark ? 1.0 : 0.30),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: surfaceColor, width: 2),
                                ),
                                clipBehavior: Clip.hardEdge,
                                child: Image.network(
                                  'https://api.dicebear.com/7.x/micah/png?seed=TechInsights',
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            'Tech Insights',
                                            style: TextStyle(
                                              color: textColor,
                                              fontSize: 14,
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.w700,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(Icons.verified, size: 12, color: Color(0xFF5E5E5E)),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '1.3M followers',
                                      style: TextStyle(
                                        color: secondaryTextColor,
                                        fontSize: 11,
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Row(
                          children: [
                            FollowButton(
                              borderRadius: 16.0,
                              customFollowWidget: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isDark ? Colors.white : const Color(0xFF2D3435),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  'Follow',
                                  style: TextStyle(
                                    color: isDark ? Colors.black : const Color(0xFFF9F9F9),
                                    fontSize: 12,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(CupertinoIcons.bell, size: 20, color: secondaryTextColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildTag('#Next.js', isDark),
                      _buildTag('#Tailwind CSS', isDark),
                      _buildTag('#Web Development', isDark),
                      _buildTag('#React', isDark),
                      _buildTag('#Tutorial', isDark),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Description
                  Text(
                    'In this comprehensive tutorial, we dive deep into building a modern, responsive website using the power of Next.js 14 and Tailwind CSS. Learn how to leverage server components, optimized images, and utility-first styling for a professional-grade production site.',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 13,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      height: 1.625, // 21.13 / 13
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Comments Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '3 Comments',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Icon(CupertinoIcons.arrow_up_down, size: 16, color: secondaryTextColor),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildComment(
                    'Marcus Chen',
                    '2 days ago',
                    'This is exactly what I needed for my portfolio project! The explanation of Tailwind\'s JIT mode was super helpful.',
                    '42',
                    'https://api.dicebear.com/7.x/micah/png?seed=Marcus',
                    textColor,
                    secondaryTextColor,
                  ),
                  const SizedBox(height: 24),
                  _buildComment(
                    'Sarah Smith',
                    '1 week ago',
                    'Could you do a follow-up on integrating this with a headless CMS like Contentful?',
                    '12',
                    'https://api.dicebear.com/7.x/micah/png?seed=Sarah',
                    textColor,
                    secondaryTextColor,
                  ),
                  const SizedBox(height: 48),
                  
                  // Up Next Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'UP NEXT',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 14,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'Autoplay',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 10,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          CupertinoSwitch(
                            value: isAutoplayEnabled,
                            activeColor: isDark ? Colors.white : const Color(0xFF5E5E5E),
                            onChanged: (value) {
                              setState(() {
                                isAutoplayEnabled = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Up Next List
                  const UpNextVideoCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1555949963-aa79dcee981c',
                    duration: '12:45',
                    title: 'Mastering React Hooks in 2024',
                    creatorName: 'Tech Insights',
                    views: '850K views',
                    profileUrl: 'https://api.dicebear.com/7.x/micah/png?seed=TechInsights',
                  ),
                  const SizedBox(height: 24),
                  const UpNextVideoCard(
                    thumbnailUrl: 'https://images.unsplash.com/photo-1498050108023-c5249f4df085',
                    duration: '18:22',
                    title: 'Advanced CSS Layouts with Grid',
                    creatorName: 'Design Code',
                    views: '2.1M views',
                    profileUrl: 'https://api.dicebear.com/7.x/micah/png?seed=DesignCode',
                  ),
                  const SizedBox(height: 64),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionPill(IconData icon, String label, Color bgColor, Color textColor) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: textColor),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE4E9EA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isDark ? Colors.grey[400] : const Color(0xFF596061),
          fontSize: 11,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildComment(String name, String date, String content, String likes, String avatarUrl, Color textColor, Color secondaryTextColor) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFE4E9EA),
          ),
          clipBehavior: Clip.hardEdge,
          child: Image.network(
            avatarUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    date,
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                content,
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(CupertinoIcons.hand_thumbsup, size: 12, color: textColor),
                  const SizedBox(width: 4),
                  Text(
                    likes,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(CupertinoIcons.hand_thumbsdown, size: 12, color: textColor),
                  const SizedBox(width: 16),
                  Text(
                    'Reply',
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 10,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _VideoDetailsHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double topPadding;
  final Color surfaceColor;
  final Color textColor;
  final VoidCallback onBack;
  final Widget video;

  _VideoDetailsHeaderDelegate({
    required this.topPadding,
    required this.surfaceColor,
    required this.textColor,
    required this.onBack,
    required this.video,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double headerHeight = topPadding > 0 ? topPadding + 56 : 80;
    
    return ClipRect(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  height: headerHeight,
                  padding: EdgeInsets.only(
                    top: topPadding > 0 ? topPadding : 24,
                    left: 24,
                    right: 24,
                    bottom: 8,
                  ),
                  decoration: BoxDecoration(
                    color: surfaceColor.withOpacity(0.80),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: onBack,
                        child: Icon(Icons.arrow_back, color: textColor),
                      ),
                      Row(
                        children: [
                          Icon(CupertinoIcons.search, size: 20, color: textColor),
                          const SizedBox(width: 16),
                          Icon(CupertinoIcons.bell, size: 20, color: textColor),
                          const SizedBox(width: 16),
                          Icon(CupertinoIcons.chat_bubble_text, size: 20, color: textColor),
                        ],
                      )
                    ],
                  ),
                ),
                // Video
                video,
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => (topPadding > 0 ? topPadding + 56 : 80) + 220.0;

  @override
  double get minExtent => 220.0;

  @override
  bool shouldRebuild(covariant _VideoDetailsHeaderDelegate oldDelegate) {
    return true;
  }
}
