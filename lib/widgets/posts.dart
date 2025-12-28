import 'package:flutter/material.dart';

class Posts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return // Post
    Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage('assets/images/route.jpg'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Route',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '8h',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.public, size: 12, color: Colors.grey[600]),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(Icons.more_horiz, color: Colors.grey[700]),
              ],
            ),
          ),

          // Post Image
          Container(
            width: double.infinity,
            height: 300,
            color: Colors.white,
            child: Image.asset(
              'assets/images/routee.jpg',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Container(
                    color: Colors.grey[100],
                    child: const Center(
                      child: Text(
                        'Route',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Post Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.favorite_border, size: 24, color: Colors.grey[700]),
                const SizedBox(width: 16),
                Icon(
                  Icons.chat_bubble_outline,
                  size: 24,
                  color: Colors.grey[700],
                ),
                const SizedBox(width: 16),
                Icon(Icons.send_outlined, size: 24, color: Colors.grey[700]),
                const Spacer(),
                Icon(Icons.bookmark_border, size: 24, color: Colors.grey[700]),
              ],
            ),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
