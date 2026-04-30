import 'package:flutter/material.dart';
import 'package:sphere/common/widgets/follow_button.dart';

class SocialMediaPost extends StatelessWidget {
  const SocialMediaPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Social Media Post'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          elevation: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/sony_sab_logo.png'), // Replace with your image asset
                      radius: 20,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Sony SAB",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(width: 5),
                              Icon(
                                Icons.check_circle,
                                color: Colors.blue,
                                size: 16,
                              ),
                            ],
                          ),
                          SizedBox(height: 2),
                          FollowButton(
                            padding: EdgeInsets.zero,
                            customFollowWidget: Text(
                              "Follow",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            customFollowingWidget: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Following",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.green),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.more_vert),
                  ],
                ),
              ),

              // Title Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  "Tina's First Day With The Gada Family | Tapu Sena Special | Taarak Mehta Ka Ooltah...",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),

              // Image Section
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(
                      Icons.image,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

              // Footer Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "95M views • 40 minutes ago",
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    Row(
                      children: [
                        Icon(Icons.thumb_up_alt_outlined, size: 20),
                        SizedBox(width: 8),
                        Icon(Icons.share_outlined, size: 20),
                        SizedBox(width: 8),
                        Icon(Icons.favorite_border, size: 20),
                        SizedBox(width: 8),
                        Icon(Icons.send_outlined, size: 20),
                      ],
                    )
                  ],
                ),
              ),

              // Action Buttons Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.thumb_up_alt_outlined, size: 20),
                        SizedBox(width: 4),
                        Text("85K"),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.share_outlined, size: 20),
                        SizedBox(width: 4),
                        Text("Share"),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.favorite_border, size: 20),
                        SizedBox(width: 4),
                        Text("50K"),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.send_outlined, size: 20),
                        SizedBox(width: 4),
                        Text("Send"),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
