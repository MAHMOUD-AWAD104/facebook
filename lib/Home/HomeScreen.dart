import 'package:flutter/material.dart';

class FacebookHomeScreen extends StatelessWidget {
  const FacebookHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Image.asset('assets/icons/Facebook.png', height: 25),
                    const Spacer(),
                    _buildIconButton(Icons.add_circle, Colors.grey[800]!),
                    const SizedBox(width: 12),
                    _buildIconButton(Icons.search, Colors.grey[800]!),
                    const SizedBox(width: 12),
                    // _buildIconButton(Icons.message, Colors.grey[800]!),
                    const CircleAvatar(
                      radius: 15,
                      backgroundImage: AssetImage('assets/icons/Messenger.png'),
                    ),
                  ],
                ),
              ),

              // Navigation Tabs
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavIcon(Icons.home, true),
                    _buildNavIcon(Icons.ondemand_video_outlined, false),
                    _buildNavIcon(Icons.store_outlined, false),
                    _buildNavIcon(Icons.group_outlined, false),
                    _buildNavIcon(Icons.notifications_outlined, false),
                    _buildProfileIcon(),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Create Post Section
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage('assets/images/model1.jpg'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "What's in Your Mind?",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.photo_library,
                      color: Colors.green[600],
                      size: 28,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Stories Section
              Container(
                color: Colors.white,
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(8),
                  children: [
                    _buildCreateStory(),
                    _buildStory(
                      'assets/images/model2.jpg',
                      'assets/images/image1.jpg',
                    ),
                    _buildStory(
                      'assets/images/model3.jpg',
                      'assets/images/image2.jpg',
                    ),
                    _buildStory(
                      'assets/images/image3.jpg',
                      'assets/images/model4.jpg',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Post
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
                            backgroundImage: AssetImage(
                              'assets/images/route.jpg',
                            ),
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
                                    Icon(
                                      Icons.public,
                                      size: 12,
                                      color: Colors.grey[600],
                                    ),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 24,
                            color: Colors.grey[700],
                          ),
                          const SizedBox(width: 16),
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 24,
                            color: Colors.grey[700],
                          ),
                          const SizedBox(width: 16),
                          Icon(
                            Icons.send_outlined,
                            size: 24,
                            color: Colors.grey[700],
                          ),
                          const Spacer(),
                          Icon(
                            Icons.bookmark_border,
                            size: 24,
                            color: Colors.grey[700],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }

  Widget _buildNavIcon(IconData icon, bool isActive) {
    return Icon(
      icon,
      size: 28,
      color: isActive ? const Color(0xFF1877F2) : Colors.grey[600],
    );
  }

  Widget _buildProfileIcon() {
    return const CircleAvatar(
      radius: 14,
      backgroundImage: AssetImage('assets/images/model1.jpg'),
    );
  }

  Widget _buildCreateStory() {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: AssetImage('assets/images/model1.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.white,
                    alignment: Alignment.center,
                    child: const Text(
                      'Create a\nStory',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color(0xFF1877F2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStory(String imageUrl, String avatarUrl) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: AssetImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black.withOpacity(0.3), Colors.transparent],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1877F2), width: 3),
                image: DecorationImage(
                  image: AssetImage(avatarUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
