import 'package:flutter/material.dart';
import 'package:sphere/util/helpers/helper_functions.dart';

class HomeTabsComponent extends StatefulWidget {
  const HomeTabsComponent({super.key});

  @override
  State<HomeTabsComponent> createState() => _HomeTabsComponentState();
}

class _HomeTabsComponentState extends State<HomeTabsComponent> {
  int _selectedIndex = 0;

  final List<String> _tabs = ['For You', 'Following', 'Trending'];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = THelperFunctions.isDarkMode(context);
    final activeColor = isDarkMode ? Colors.white : Colors.black;
    final inactiveColor = const Color(0xFF64748B);
    final borderColor = isDarkMode ? Colors.white24 : const Color(0xFFF1F5F9);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final isSelected = _selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedIndex = index;
                });
              },
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.only(top: 16, bottom: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? activeColor : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  _tabs[index],
                  style: TextStyle(
                    color: isSelected ? activeColor : inactiveColor,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                    height: 20 / 14, // line-height: 20px
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
