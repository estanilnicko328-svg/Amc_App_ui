import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late PageController _pageController;
  int _currentIndex = 0;
  final Map<int, VideoPlayerController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  VideoPlayerController _initializeVideoController(String videoUrl) {
    final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    controller.initialize().then((_) {
      setState(() {});
      controller.play();
      controller.setLooping(true);
    }).catchError((error) {
      print('Error loading video: $error');
    });
    return controller;
  }

  @override
  Widget build(BuildContext context) {
    // Sample data for reels with video URLs
    final List<Map<String, dynamic>> reels = [
      {
        'username': 'john_doe',
        'description': 'Check out this amazing sunset! 🌅 #nature #sunset',
        'likes': '125K',
        'comments': '1.2K',
        'videoUrl': 'https://www.w3schools.com/html/mov_bbb.mp4',
      },
      {
        'username': 'jane_smith',
        'description': 'Morning workout routine 💪 #fitness #workout',
        'likes': '89K',
        'comments': '543',
        'videoUrl': 'https://www.w3schools.com/html/mov_bbb.mp4',
      },
      {
        'username': 'travel_lover',
        'description': 'Exploring Paris 🇫🇷 #travel #paris #wanderlust',
        'likes': '256K',
        'comments': '3.4K',
        'videoUrl': 'https://www.w3schools.com/html/mov_bbb.mp4',
      },
      {
        'username': 'foodie_paradise',
        'description': 'Making pizza at home 🍕 #food #cooking #pizza',
        'likes': '67K',
        'comments': '892',
        'videoUrl': 'https://www.w3schools.com/html/mov_bbb.mp4',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
          // Pause previous video and play new one
          if (_controllers.containsKey(index - 1)) {
            _controllers[index - 1]!.pause();
          }
          if (_controllers.containsKey(index + 1)) {
            _controllers[index + 1]!.pause();
          }
        },
        itemCount: reels.length,
        itemBuilder: (context, index) {
          final reel = reels[index];

          // Initialize video controller if not already done
          if (!_controllers.containsKey(index)) {
            _controllers[index] = _initializeVideoController(reel['videoUrl']);
          }

          final controller = _controllers[index]!;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Video player
              controller.value.isInitialized
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          if (controller.value.isPlaying) {
                            controller.pause();
                          } else {
                            controller.play();
                          }
                        });
                      },
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AspectRatio(
                            aspectRatio: controller.value.aspectRatio,
                            child: VideoPlayer(controller),
                          ),
                          // Play/Pause button overlay
                          if (!controller.value.isPlaying)
                            Center(
                              child: Icon(
                                Icons.play_circle_outline,
                                size: 80,
                                color: Colors.white54,
                              ),
                            ),
                        ],
                      ),
                    )
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.purple.shade800,
                            Colors.pink.shade600,
                          ],
                        ),
                      ),
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      ),
                    ),
              // Right side action buttons
              Positioned(
                right: 10,
                bottom: 80,
                child: Column(
                  children: [
                    _buildActionButton(Icons.favorite_border, reel['likes']),
                    const SizedBox(height: 20),
                    _buildActionButton(Icons.chat_bubble_outline, reel['comments']),
                    const SizedBox(height: 20),
                    _buildActionButton(Icons.send_outlined, 'Share'),
                    const SizedBox(height: 20),
                    _buildActionButton(Icons.more_vert, ''),
                  ],
                ),
              ),
              // Bottom content (username and description)
              Positioned(
                left: 10,
                right: 60,
                bottom: 30,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '@${reel['username']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      reel['description'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              // Top header
              Positioned(
                top: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.video_library_outlined, color: Colors.white, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Reels',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String count) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 32),
        if (count.toString().isNotEmpty)
          Text(
            count,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
      ],
    );
  }
}

