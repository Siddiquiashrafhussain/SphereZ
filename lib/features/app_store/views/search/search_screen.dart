import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  
  bool _isSearching = false;

  final List<String> _recentSearches = [
    'flutter development',
    'sourdough recipe',
    'tech news',
    'lofi hip hop radio',
    'gym motivation',
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _isSearching = _searchController.text.isNotEmpty;
      });
    });
    // Request focus after the screen is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_searchFocusNode);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;
    final searchBgColor = isDark ? Colors.grey[900]! : Colors.grey[200]!;
    final secondaryTextColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Get.back(),
        ),
        titleSpacing: 0,
        title: Container(
          height: 40,
          margin: const EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: searchBgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            style: TextStyle(color: textColor, fontSize: 16),
            decoration: InputDecoration(
              hintText: 'Search...',
              hintStyle: TextStyle(color: secondaryTextColor, fontSize: 16),
              prefixIcon: Icon(CupertinoIcons.search, color: secondaryTextColor, size: 20),
              suffixIcon: _isSearching
                  ? IconButton(
                      icon: Icon(CupertinoIcons.clear_thick_circled, color: secondaryTextColor, size: 18),
                      onPressed: () {
                        _searchController.clear();
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: _isSearching ? _buildSearchResults(textColor, secondaryTextColor) : _buildExploreView(textColor, secondaryTextColor),
    );
  }

  Widget _buildSearchResults(Color textColor, Color secondaryTextColor) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(CupertinoIcons.search, size: 48, color: secondaryTextColor),
          const SizedBox(height: 16),
          Text(
            'Searching for "${_searchController.text}"...',
            style: TextStyle(color: secondaryTextColor, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildExploreView(Color textColor, Color secondaryTextColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final chipBgColor = isDark ? Colors.grey[800] : Colors.grey[200];
    
    return CustomScrollView(
      slivers: [
        // Recent Searches
        if (_recentSearches.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'See all',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _recentSearches.map((search) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: chipBgColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(CupertinoIcons.time, size: 14, color: secondaryTextColor),
                            const SizedBox(width: 6),
                            Text(
                              search,
                              style: TextStyle(
                                color: textColor,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          
        // Explore Grid (Mock)
        SliverPadding(
          padding: const EdgeInsets.all(2),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 2,
              crossAxisSpacing: 2,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final imgUrl = 'https://picsum.photos/seed/search_$index/300/300';
                return Container(
                  color: Colors.grey[300],
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        imgUrl,
                        fit: BoxFit.cover,
                      ),
                      // Add random icons (video, multi-image) to some blocks
                      if (index % 5 == 0)
                        const Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(CupertinoIcons.play_rectangle_fill, color: Colors.white, size: 18),
                        ),
                      if (index % 7 == 0)
                        const Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(CupertinoIcons.square_fill_on_square_fill, color: Colors.white, size: 16),
                        ),
                    ],
                  ),
                );
              },
              childCount: 30, // 30 mock explore items
            ),
          ),
        ),
      ],
    );
  }
}
