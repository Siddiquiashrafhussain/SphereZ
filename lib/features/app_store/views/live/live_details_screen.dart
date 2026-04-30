import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class LiveDetailsScreen extends StatelessWidget {
  const LiveDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF09090B) : const Color(0xFFF9F9F9);
    final surfaceColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3435);
    final secondaryTextColor = isDark ? Colors.grey[400]! : const Color(0xFF596061);
    final dividerColor = isDark ? Colors.grey[800]! : const Color(0xFFEBEEEF);

    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          // Simulated Video Player Header
          _buildVideoPlayerHeader(context),
          
          // Metadata and Chat
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    color: bgColor,
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          'How to Build a Modern Website with Next.js and Tailwind CSS',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        // Viewers and Time
                        Row(
                          children: [
                            Text(
                              '15k watching',
                              style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 12,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFACB3B4), shape: BoxShape.circle)),
                            const SizedBox(width: 12),
                            Text(
                              '1 hour ago',
                              style: TextStyle(
                                color: secondaryTextColor,
                                fontSize: 12,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        
                        // Actions Row
                        _buildActionsRow(isDark),
                        const SizedBox(height: 32),
                        Divider(height: 1, thickness: 1, color: dividerColor),
                        const SizedBox(height: 32),
                        
                        // Creator Row
                        _buildCreatorRow(isDark, textColor, secondaryTextColor),
                      ],
                    ),
                  ),
                ),
                
                // Live Chat Section
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Container(
                    color: surfaceColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Chat Header
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          decoration: BoxDecoration(
                            border: Border(bottom: BorderSide(color: dividerColor)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Live Chat',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Icon(CupertinoIcons.chevron_down, color: secondaryTextColor, size: 16),
                            ],
                          ),
                        ),
                        
                        // Chat Messages
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildChatMessage('Hussain@123', 'hi hellow', isDark, secondaryTextColor, textColor, avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=123'),
                              _buildChatMessage('Hussain@153', 'hi hellow', isDark, secondaryTextColor, textColor, avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=153'),
                              _buildChatMessage('Hussain@200', 'hi hellow. Excited for this tutorial!', isDark, secondaryTextColor, textColor, avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=200'),
                              _buildChatMessage('Hussain@300', 'hi hellow. Tailwind is the best!', isDark, secondaryTextColor, textColor, avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=300'),
                              _buildChatMessage('JohnDoe_Dev', 'How do I implement custom fonts?', isDark, secondaryTextColor, textColor, initials: 'JD', initialsBg: const Color(0xFFF8D9F6), initialsColor: const Color(0xFF614A61)),
                              _buildChatMessage('JaneSmith', 'hi hellow from NY', isDark, secondaryTextColor, textColor, avatarUrl: 'https://api.dicebear.com/7.x/avataaars/png?seed=Jane'),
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
          
          // Chat Input Area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              border: Border(top: BorderSide(color: dividerColor)),
            ),
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF2D3748) : const Color(0xFFF2F4F4),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.smiley, color: secondaryTextColor, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Send a message....',
                        style: TextStyle(
                          color: isDark ? Colors.grey[500] : const Color(0xFF6B7280),
                          fontSize: 14,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    Icon(CupertinoIcons.paperplane_fill, color: secondaryTextColor, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayerHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 280, // Approximate height for the player
      decoration: const BoxDecoration(
        color: Color(0xFFD3DBDD),
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1498050108023-c5249f4df085'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Overlay
          Container(color: Colors.black.withOpacity(0.3)),
          
          // Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          
          // Top Right Icons (Search, Bell, Messages)
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 16,
            child: Row(
              children: [
                const Icon(CupertinoIcons.search, color: Colors.white, size: 24),
                const SizedBox(width: 16),
                const Icon(CupertinoIcons.bell, color: Colors.white, size: 24),
                const SizedBox(width: 16),
                const Icon(CupertinoIcons.chat_bubble_text, color: Colors.white, size: 24),
              ],
            ),
          ),

          // Play Button Centered
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(Icons.play_arrow, color: Colors.white, size: 32),
              ),
            ),
          ),
          
          // LIVE Pill and Timer
          Positioned(
            bottom: 16,
            left: 16,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF9E3F4E),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Row(
                    children: [
                      Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      const Text(
                        'LIVE',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                '6:07:25',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsRow(bool isDark) {
    final actionBgColor = isDark ? const Color(0xFF2D3748) : const Color(0xFFF2F4F4);
    final actionTextColor = isDark ? Colors.white : const Color(0xFF2D3435);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Like & Dislike
          Container(
            decoration: BoxDecoration(
              color: actionBgColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: () {},
                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.hand_thumbsup, color: actionTextColor, size: 18),
                        const SizedBox(width: 8),
                        Text('1.2k', style: TextStyle(color: actionTextColor, fontSize: 14, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
                Container(width: 1, height: 20, color: Colors.grey.withOpacity(0.3)),
                InkWell(
                  onTap: () {},
                  borderRadius: const BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Icon(CupertinoIcons.hand_thumbsdown, color: actionTextColor, size: 18),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Share
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: actionBgColor, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Icon(CupertinoIcons.arrow_turn_up_right, color: actionTextColor, size: 18),
                const SizedBox(width: 8),
                Text('Share', style: TextStyle(color: actionTextColor, fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Save
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: actionBgColor, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Icon(CupertinoIcons.bookmark, color: actionTextColor, size: 18),
                const SizedBox(width: 8),
                Text('Save', style: TextStyle(color: actionTextColor, fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreatorRow(bool isDark, Color textColor, Color secondaryTextColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: NetworkImage('https://api.dicebear.com/7.x/avataaars/png?seed=TechInsights'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Tech Insights', 
                            style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w700),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.check_circle, color: Color(0xFF5E5E5E), size: 14),
                      ],
                    ),
                    Text('1.3M followers', style: TextStyle(color: secondaryTextColor, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        FollowButton(
          borderRadius: 20.0,
          customFollowWidget: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF5E5E5E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text('Follow', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }

  Widget _buildChatMessage(
    String name,
    String message,
    bool isDark,
    Color secondaryTextColor,
    Color textColor,
    {String? avatarUrl, String? initials, Color? initialsBg, Color? initialsColor}
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: initialsBg ?? const Color(0xFFD3DBDD),
              borderRadius: BorderRadius.circular(10),
              image: avatarUrl != null ? DecorationImage(image: NetworkImage(avatarUrl), fit: BoxFit.cover) : null,
            ),
            child: initials != null
                ? Center(child: Text(initials, style: TextStyle(color: initialsColor, fontSize: 12, fontWeight: FontWeight.w700)))
                : null,
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(color: secondaryTextColor, fontSize: 12, fontWeight: FontWeight.w700)),
                Text(message, style: TextStyle(color: textColor, fontSize: 14, fontWeight: FontWeight.w400)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
