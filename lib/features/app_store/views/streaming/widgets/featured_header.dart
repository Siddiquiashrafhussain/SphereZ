import 'dart:async';
import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Netflix/Hotstar-style auto-scrolling hero banner with cinematic gradients.
class FeaturedHeader extends StatefulWidget {
  final List<FeaturedItem> items;
  final Duration autoScrollDuration;

  const FeaturedHeader({
    super.key,
    required this.items,
    this.autoScrollDuration = const Duration(seconds: 6),
  });

  @override
  State<FeaturedHeader> createState() => _FeaturedHeaderState();
}

class _FeaturedHeaderState extends State<FeaturedHeader> {
  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(widget.autoScrollDuration, (_) {
      if (!mounted) return;
      final next = (_currentPage + 1) % widget.items.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final heroHeight = screenWidth < 600 ? 520.0 : 680.0;

    return SizedBox(
      height: heroHeight,
      child: Stack(
        children: [
          // PageView of hero slides
          PageView.builder(
            controller: _pageController,
            itemCount: widget.items.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return _HeroSlide(item: item, height: heroHeight);
            },
          ),

          // Bottom content overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildContentOverlay(),
          ),
        ],
      ),
    );
  }

  Widget _buildContentOverlay() {
    final item = widget.items[_currentPage];

    return Container(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tag badge
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.white.withOpacity(0.15)),
                ),
                child: Text(
                  item.tag,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Title — large & bold
          Text(
            item.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),

          // Description
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withOpacity(0.65),
              fontSize: 13,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          // Buttons row
          Row(
            children: [
              // Play button
              _PlayButton(label: item.playLabel, onTap: item.onPlay),
              const SizedBox(width: 12),
              // Watchlist button
              _GlassButton(
                icon: CupertinoIcons.plus,
                label: 'Watchlist',
                onTap: item.onWatchlist,
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Dot indicators
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(widget.items.length, (i) {
                final isActive = i == _currentPage;
                return GestureDetector(
                  onTap: () {
                    _pageController.animateToPage(i,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeOut,
                    width: isActive ? 24 : 8,
                    height: 8,
                    margin: EdgeInsets.only(right: i < widget.items.length - 1 ? 6 : 0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      color: isActive ? Colors.white : Colors.white.withOpacity(0.25),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single hero slide with image + cinematic gradients.
class _HeroSlide extends StatelessWidget {
  final FeaturedItem item;
  final double height;

  const _HeroSlide({required this.item, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.network(
            item.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: const Color(0xFF1A1B20),
              child: const Center(
                child: Icon(CupertinoIcons.tv, color: Colors.white12, size: 64),
              ),
            ),
          ),
          // Bottom gradient — deep fade into bg
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  const Color(0xFF0D0E12),
                  const Color(0xFF0D0E12).withOpacity(0.85),
                  const Color(0xFF0D0E12).withOpacity(0.30),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.18, 0.45, 0.8],
              ),
            ),
          ),
          // Left vignette
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  const Color(0xFF0D0E12).withOpacity(0.50),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.5],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// White, solid "Play" CTA.
class _PlayButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;

  const _PlayButton({required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(CupertinoIcons.play_fill, color: Color(0xFF1A1B20), size: 16),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF1A1B20),
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Glassmorphism secondary button.
class _GlassButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _GlassButton({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Material(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: onTap ?? () {},
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withOpacity(0.18)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FeaturedItem {
  final String tag;
  final String title;
  final String description;
  final String playLabel;
  final String imageUrl;
  final String type; // 'movie' or 'tv_show'
  final VoidCallback? onPlay;
  final VoidCallback? onWatchlist;

  const FeaturedItem({
    required this.tag,
    required this.title,
    required this.description,
    required this.playLabel,
    required this.imageUrl,
    this.type = 'movie',
    this.onPlay,
    this.onWatchlist,
  });
}
