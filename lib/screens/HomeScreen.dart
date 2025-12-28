import 'package:facebook/widgets/posts.dart';
import 'package:flutter/material.dart';

import '../widgets/circle_icon_button.dart';
import '../widgets/nav_icon.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/story_item.dart';
import '../widgets/create_story.dart';

class HomeScreen extends StatelessWidget {
  // const HomeScreen({Key? key}) : super(key: key);
  static const String routName = 'home';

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
                    Image.asset('assets/icons/Facebook.png', height: 20),
                    const Spacer(),
                    CircleIconButton(
                      icon: Icons.add_circle,
                      color: Colors.grey[800]!,
                    ),
                    const SizedBox(width: 12),
                    CircleIconButton(
                      icon: Icons.search,
                      color: Colors.grey[800]!,
                    ),
                    const SizedBox(width: 12),
                    const ProfileAvatar(
                      image: 'assets/icons/Messenger.png',
                      radius: 15,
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
                  children: const [
                    NavIcon(icon: Icons.home, isActive: true),
                    NavIcon(icon: Icons.ondemand_video_outlined),
                    NavIcon(icon: Icons.store_outlined),
                    NavIcon(icon: Icons.group_outlined),
                    NavIcon(icon: Icons.notifications_outlined),
                    ProfileAvatar(
                      image: 'assets/images/model1.jpg',
                      radius: 14,
                    ),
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
                  children: const [
                    CreateStory(),
                    StoryItem(
                      image: 'assets/images/model2.jpg',
                      avatar: 'assets/images/image1.jpg',
                    ),
                    StoryItem(
                      image: 'assets/images/model3.jpg',
                      avatar: 'assets/images/image2.jpg',
                    ),
                    StoryItem(
                      image: 'assets/images/image3.jpg',
                      avatar: 'assets/images/model4.jpg',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Posts(),
              const SizedBox(height: 8),
              Posts(),
              const SizedBox(height: 8),
              Posts(),
              const SizedBox(height: 8),
              Posts(),
            ],
          ),
        ),
      ),
    );
  }
}
