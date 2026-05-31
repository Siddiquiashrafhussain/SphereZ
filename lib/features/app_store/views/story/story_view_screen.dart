import 'package:flutter/material.dart';

class StoryItem {
  final String mediaUrl;
  final Duration duration;
  final String timeAgo;

  const StoryItem({
    required this.mediaUrl,
    this.duration = const Duration(seconds: 5),
    this.timeAgo = '1h',
  });
}

class StoryUser {
  final String username;
  final String avatarUrl;
  final List<StoryItem> stories;

  const StoryUser({
    required this.username,
    required this.avatarUrl,
    required this.stories,
  });
}

class StoryViewScreen extends StatefulWidget {
  final List<StoryUser> users;
  final int initialUserIndex;

  const StoryViewScreen({
    super.key,
    required this.users,
    this.initialUserIndex = 0,
  });

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen> with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;
  
  int _currentUserIndex = 0;
  int _currentStoryIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentUserIndex = widget.initialUserIndex;
    _pageController = PageController(initialPage: widget.initialUserIndex);
    
    _animationController = AnimationController(vsync: this);
    
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationController.stop();
        _animationController.reset();
        setState(() {
          if (_currentStoryIndex + 1 < widget.users[_currentUserIndex].stories.length) {
            _currentStoryIndex += 1;
            _loadStory();
          } else {
            // Out of stories for this user, go to next user
            if (_currentUserIndex + 1 < widget.users.length) {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            } else {
              // Out of all stories
              Navigator.of(context).pop();
            }
          }
        });
      }
    });

    _loadStory();
  }

  void _loadStory({bool animateToPage = false}) {
    _animationController.stop();
    _animationController.reset();
    
    final story = widget.users[_currentUserIndex].stories[_currentStoryIndex];
    _animationController.duration = story.duration;
    
    // In a real app, you might wait for image to load before playing
    // For now, we just start playing immediately
    _animationController.forward();
    
    if (animateToPage) {
      _pageController.animateToPage(
        _currentUserIndex,
        duration: const Duration(milliseconds: 1),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onTapDown(TapDownDetails details) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double dx = details.globalPosition.dx;

    if (dx < screenWidth / 3) {
      // Tap Left -> Previous
      setState(() {
        if (_currentStoryIndex > 0) {
          _currentStoryIndex -= 1;
          _loadStory();
        } else {
          if (_currentUserIndex > 0) {
            _currentUserIndex -= 1;
            _currentStoryIndex = widget.users[_currentUserIndex].stories.length - 1;
            _pageController.previousPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        }
      });
    } else {
      // Tap Right -> Next
      setState(() {
        if (_currentStoryIndex + 1 < widget.users[_currentUserIndex].stories.length) {
          _currentStoryIndex += 1;
          _loadStory();
        } else {
          if (_currentUserIndex + 1 < widget.users.length) {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          } else {
            Navigator.of(context).pop();
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTapDown: _onTapDown,
        onLongPress: () => _animationController.stop(),
        onLongPressUp: () => _animationController.forward(),
        child: PageView.builder(
          controller: _pageController,
          physics: const ClampingScrollPhysics(), // Custom physics to handle overscroll could be added
          onPageChanged: (index) {
            setState(() {
              _currentUserIndex = index;
              _currentStoryIndex = 0;
              _loadStory();
            });
          },
          itemCount: widget.users.length,
          itemBuilder: (context, i) {
            final user = widget.users[i];
            // Only show stories if it's the current active user being viewed
            // to avoid rendering active animations for background pages
            final bool isActivePage = i == _currentUserIndex;
            
            final StoryItem currentStory = isActivePage 
                ? user.stories[_currentStoryIndex] 
                : user.stories.first;

            return Stack(
              fit: StackFit.expand,
              children: [
                // Story Image
                Image.network(
                  currentStory.mediaUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    );
                  },
                ),
                
                // Gradient Overlay for Text Visibility
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 120,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // Top UI (Progress Bars + User Info)
                SafeArea(
                  child: Column(
                    children: [
                      // Progress Bars
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                        child: Row(
                          children: user.stories.asMap().entries.map((entry) {
                            int storyIndex = entry.key;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                                child: _AnimatedBar(
                                  animController: _animationController,
                                  position: storyIndex,
                                  currentIndex: isActivePage ? _currentStoryIndex : 0,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      
                      // User Info Row
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: NetworkImage(user.avatarUrl),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              user.username,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              currentStory.timeAgo,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.white),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Bottom Input Area
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: TextField(
                                style: const TextStyle(color: Colors.white),
                                textAlignVertical: TextAlignVertical.center,
                                decoration: InputDecoration(
                                  hintText: 'Send message',
                                  hintStyle: const TextStyle(color: Colors.white70),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(color: Colors.white.withOpacity(0.5)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: const BorderSide(color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.favorite_border, color: Colors.white, size: 28),
                          const SizedBox(width: 16),
                          const Icon(Icons.send, color: Colors.white, size: 28),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  final AnimationController animController;
  final int position;
  final int currentIndex;

  const _AnimatedBar({
    Key? key,
    required this.animController,
    required this.position,
    required this.currentIndex,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              _buildContainer(
                double.infinity,
                position < currentIndex
                    ? Colors.white
                    : Colors.white.withOpacity(0.3),
              ),
              if (position == currentIndex)
                AnimatedBuilder(
                  animation: animController,
                  builder: (context, child) {
                    return _buildContainer(
                      constraints.maxWidth * animController.value,
                      Colors.white,
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }

  Container _buildContainer(double width, Color color) {
    return Container(
      height: 3.0,
      width: width,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(
          color: Colors.black26,
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(3.0),
      ),
    );
  }
}
