import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Top10List extends StatelessWidget {
  final List<Top10Item> items;

  const Top10List({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 320,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Padding(
            padding: EdgeInsets.only(right: index < items.length - 1 ? 40 : 0),
            child: _Top10Card(
              rank: index + 1,
              imageUrl: item.imageUrl,
              onTap: item.onTap,
            ),
          );
        },
      ),
    );
  }
}

class Top10Item {
  final String imageUrl;
  final VoidCallback? onTap;
  const Top10Item({required this.imageUrl, this.onTap});
}

class _Top10Card extends StatefulWidget {
  final int rank;
  final String imageUrl;
  final VoidCallback? onTap;

  const _Top10Card({
    required this.rank,
    required this.imageUrl,
    this.onTap,
  });

  @override
  State<_Top10Card> createState() => _Top10CardState();
}

class _Top10CardState extends State<_Top10Card> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap ?? () {},
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        cursor: SystemMouseCursors.click,
        child: AnimatedScale(
          scale: _hovering ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          child: SizedBox(
            width: 200,
            height: 300,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Huge rank number
                Positioned(
                  left: -25,
                  bottom: 0,
                  child: Text(
                    widget.rank.toString(),
                    style: TextStyle(
                      fontSize: 160,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w900,
                      height: 1,
                      letterSpacing: -8,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 2.5
                        ..color = Colors.white.withOpacity(0.12),
                    ),
                  ),
                ),
                // Poster image
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 0,
                  child: Container(
                    height: 260,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(_hovering ? 0.70 : 0.50),
                          blurRadius: _hovering ? 35 : 25,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.network(
                              widget.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: const Color(0xFF1E1F23),
                                child: const Center(
                                  child: Icon(CupertinoIcons.film,
                                      color: Colors.white12, size: 36),
                                ),
                              ),
                            ),
                          ),
                          // Border overlay
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.06)),
                              ),
                            ),
                          ),
                          // Hover play
                          AnimatedOpacity(
                            opacity: _hovering ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 200),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.35),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white.withOpacity(0.20),
                                    border: Border.all(
                                        color: Colors.white.withOpacity(0.35)),
                                  ),
                                  child: const Icon(CupertinoIcons.play_fill,
                                      color: Colors.white, size: 18),
                                ),
                              ),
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
        ),
      ),
    );
  }
}
