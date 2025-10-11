import 'package:flutter/material.dart';

class StoryScreen extends StatelessWidget {
  const StoryScreen ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildStoryItem('Your Story', isAdd: true),
          _buildStoryItem('Username1'),
          _buildStoryItem('Username2'),
          _buildStoryItem('Username3'),
          _buildStoryItem('Username4'),
          _buildStoryItem('Username5'),
          _buildStoryItem('Username6'),
          _buildStoryItem('Username7'),
          _buildStoryItem('Username8'),
        ],
      ),
    );
  }

  Widget _buildStoryItem(String name, {bool isAdd = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 72,
                height: 72,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  gradient: isAdd
                      ? null
                      : const LinearGradient(
                    colors: [
                      Colors.purple,
                      Colors.blueAccent,
                      Colors.pinkAccent,
                      Colors.yellow,
                      Colors.pink,
                      Colors.orange,
                      Colors.greenAccent,
                      Colors.red,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: isAdd
                      ? const Icon(Icons.add, color: Colors.black)
                      : const SizedBox(),
                ),
              ),
              if (isAdd)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
